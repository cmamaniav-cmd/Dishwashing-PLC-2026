#!/usr/bin/env python3
from pathlib import Path
import hashlib, csv, xml.etree.ElementTree as ET, collections, statistics
B=Path(__file__).resolve().parents[1]
manifest=B/'MANIFIESTO_SHA256.txt'
for l in manifest.read_text(encoding='utf-8').splitlines():
 h,p=l.split('  ',1); assert hashlib.sha256((B/p).read_bytes()).hexdigest()==h,p
r=ET.parse(B/'01_PLC/PLC_definitivo_ST.L5X').getroot()
assert len(r.findall('./Controller/Tags/Tag'))==69
assert [(x.get('Name'),x.get('Type')) for x in r.findall('.//Routine')]==[('MainRoutine','RLL'),('texto_estructurado','ST')]
assert [x.findtext('Text').strip() for x in r.findall('.//Rung')]==['JSR(texto_estructurado,0);']
with (B/'10_Resultados/FINAL/02_Traza_45_piezas.csv').open(encoding='utf-8-sig') as f: rows=list(csv.DictReader(f))
assert len(rows)==45 and collections.Counter(x['clase'] for x in rows)=={'P':16,'T':15,'C':14}
assert all(float(x['recepcion_s'])-float(x['emision_s'])==143 for x in rows)
assert all(x['destino_reportado']=={'P':'I','T':'D','C':'C'}[x['clase']] for x in rows)
assert sum(a['clase']!=b['clase'] for a,b in zip(rows,rows[1:]) if a['corrida']==b['corrida'])==33
print('PASS: SHA-256, estructura L5X ST, 45 registros, 33 transiciones. No valida mediciones ni runtime.')
