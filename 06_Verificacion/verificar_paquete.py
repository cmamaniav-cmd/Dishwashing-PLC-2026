#!/usr/bin/env python3
"""Comprobación estática reproducible. No ejecuta PLC ni planta."""
from pathlib import Path
import xml.etree.ElementTree as ET
import csv, re, itertools, hashlib
B=Path(__file__).resolve().parents[1]
p=B/'01_PLC/PLC_definitivo_Ladder.L5X'
c=ET.parse(p).getroot().find('Controller')
tags=c.findall('./Tags/Tag')
routines={r.get('Name'):r for r in c.findall('./Programs/Program/Routines/Routine')}
rll={n:[r.findtext('Text').strip() for r in x.findall('./RLLContent/Rung')] for n,x in routines.items()}
order=[re.fullmatch(r'JSR\(([^,]+),0\);',x).group(1) for x in rll['MainRoutine']]
assert order==['control_general','Alimentacion','distribucion','lavadora_1','lavadora_2','union','clasificacion']
assert len(tags)==65 and sum(map(len,rll.values()))==53
assert {t.get('DataType'):sum(u.get('DataType')==t.get('DataType') for u in tags) for t in tags}=={'BOOL':59,'DINT':3,'TIMER':2,'COUNTER':1}
def field(tag,member):
    return next(m.get('Value') for t in tags if t.get('Name')==tag for m in t.findall('./Data[@Format="Decorated"]/Structure/DataValueMember') if m.get('Name')==member)
assert field('t_emisor','PRE')=='15000' and field('contador_platos','PRE')=='15'
assert sum(x.count('OTE(motor_entrada)') for seq in rll.values() for x in seq)==1
with (B/'05_Diccionario_OPC/Diccionario_tags_OPC.csv').open(encoding='utf-8-sig',newline='') as f: rows=list(csv.DictReader(f))
assert len(rows)==65 and {r['Etiqueta'] for r in rows}=={t.get('Name') for t in tags}
assert sum(r['Canal_segun_informe'] not in ('','—') for r in rows)==42
with (B/'06_Verificacion/Matriz_Ladder_ST_PlantUML.csv').open(encoding='utf-8-sig',newline='') as f: matrix=list(csv.DictReader(f))
assert len(matrix)==53 and {(r['Rutina'],int(r['Rung']),r['Ladder_original_L5X']) for r in matrix}=={(n,k,s) for n,seq in rll.items() for k,s in enumerate(seq)}
for filename in ['DISHWASHING_Logix_ST.st','DISHWASHING_IEC61131_ST.st']:
    st=(B/'03_Structured_Text'/filename).read_text(encoding='utf-8')
    marks=re.findall(r'\(\* (\w+) r(\d\d) \*\)',st)
    assert [(n,int(k)) for n,k in marks]==[(n,k) for n in order for k in range(len(rll[n]))]
# Evaluador de rungs de clasificacion: XIC/XIO/EQU, ramas OR y OTE/OTL/OTU.
def split_or(s):
    depth=0; start=0; out=[]
    for i,ch in enumerate(s):
        if ch in '[(': depth+=1
        elif ch in '])': depth-=1
        elif ch==',' and depth==0: out.append(s[start:i]);start=i+1
    return out+[s[start:]]
def cond(s,state):
    s=re.sub(r'\s','',s)
    if not s:return True
    result=True
    while s:
        if s[0]=='[':
            depth=0
            for i,ch in enumerate(s):
                if ch=='[':depth+=1
                elif ch==']':
                    depth-=1
                    if depth==0:break
            v=any(cond(x,state) for x in split_or(s[1:i]));s=s[i+1:]
        else:
            m=re.match(r'(XIC|XIO|EQU)\(([^()]*)\)',s)
            assert m,s
            op,arg=m.groups();s=s[m.end():]
            if op=='EQU':
                a,b=arg.split(',');v=state[a]==int(b)
            else:v=bool(state[arg]) if op=='XIC' else not state[arg]
        result=result and v
    return result
def ladder_sorter(run,code,left,right):
    st={'Sistema_on':run,'sensor_de_vision':code,'sorter_izquierda':left,'sorter_derecha':right}
    for line in rll['clasificacion']:
        m=re.search(r'(OTE|OTL|OTU)\(([^()]+)\);$',line)
        assert m
        op,dst=m.groups(); v=cond(line[:m.start()],st)
        if op=='OTE':st[dst]=v
        elif v:st[dst]=op=='OTL'
    return st['sorter_izquierda'],st['sorter_derecha'],st['sorter_avance']
# Modelo booleano de ST (orden de asignación y condición).
def st_sorter(run,code,left,right):
    p4,p6,p1=(run and code==x for x in (4,6,1))
    if run and p4:left=True
    if run and p6:right=True
    if p6 or p1 or not run:left=False
    if p4 or p1 or not run:right=False
    return left,right,run
n=0
for run,code,left,right in itertools.product([False,True],[0,1,4,6,9],[False,True],[False,True]):
    assert ladder_sorter(run,code,left,right)==st_sorter(run,code,left,right)
    n+=1
print(f'PASS: 65 etiquetas, 53 rungs, 7 JSR; 46 bloques ST por fuente.')
print('PASS: diccionario y matriz cotejados con el L5X.')
scene=B/'02_FactoryIO/diswashin.factoryio'
sroot=ET.parse(scene).getroot()
zero='00000000-0000-0000-0000-000000000000'
points={x.get('Key'):x for x in sroot.findall('./Object/OperatingMode/GroupIO/*') if x.get('Key')}
opc=sroot.find('./Drivers/OPCClientDA')
items=[i for i in opc if i.tag.startswith('Item')]
assert len(items)==70 and opc.find('Server').get('ProgID')=='RSLinx OPC Server'
linked={}; nin=nout=0
for item in items:
    ik,ok=item.get('InputPointIOKey'),item.get('OutputPointIOKey')
    assert ik==zero or ok==zero
    if ik==ok==zero: continue
    name=item.get('ItemName'); key=ik if ik!=zero else ok
    assert key in points and name.startswith('[PLC]')
    point=points[key]; symbol=name[5:]
    assert symbol in {t.get('Name') for t in tags} and symbol not in linked
    assert point.tag.endswith('Input' if ik!=zero else 'Output')
    nin+=ik!=zero; nout+=ok!=zero
    linked[symbol]=point.get('Name').strip().casefold()
assert len(linked)==42 and (nin,nout)==(10,32)
assert linked=={r['Etiqueta']:r['Canal_segun_informe'].strip().casefold() for r in rows if r['Canal_segun_informe'] not in ('','—')}
print('PASS: 70 ítems OPC guardados; 42 enlaces (10 entradas, 32 salidas), todos coincidentes con el diccionario y el L5X.')
print('SHA256 Factory I/O:',hashlib.sha256(scene.read_bytes()).hexdigest())
diag=B/'04_PlantUML'
assert len(list(diag.glob('*.dot')))==7
for dot in sorted(diag.glob('*.dot')):
    source=dot.with_suffix('.puml').read_text(encoding='utf-8').strip()
    assert source=='@startdot\n'+dot.read_text(encoding='utf-8').strip()+'\n@enddot'
    assert (diag/'render'/f'{dot.stem}.png').read_bytes().startswith(b'\x89PNG\r\n\x1a\n')
    assert ET.parse(diag/'render'/f'{dot.stem}.svg').getroot().tag.endswith('svg')
print('PASS: 7 fuentes DOT encapsuladas en PlantUML; 7 PNG y 7 SVG presentes y legibles.')
print(f'PASS: {n}/40 combinaciones booleanas del sorter: modelo Ladder vs modelo ST al fin del barrido.')
print('SHA256 L5X:',hashlib.sha256(p.read_bytes()).hexdigest())
print('No acredita compilación ST, equivalencia temporal, funcionamiento ni render PlantUML nativo.')
