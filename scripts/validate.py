#!/usr/bin/env python3
from pathlib import Path
import struct
import xml.etree.ElementTree as ET
r=Path(__file__).resolve().parents[1]/'overlay'
for p in r.rglob('*.xml'):
    ET.parse(p)
patterns=r/'_inc/sigil/patterns'
for collection in patterns.iterdir():
    for intensity in ('intense','balanced','subtle','off'):
        for res,size in [('hd',1440),('native',720)]:
            for kind in ('home','grid'):
                p=collection/intensity/res/(kind+'.png')
                with p.open('rb') as f:
                    data=f.read(24)
                assert data[:8]==b'\x89PNG\r\n\x1a\n',p
                assert struct.unpack('>II',data[16:24])==(size,size),p
icons=list((r/'_inc/icons').rglob('*.png'))
for p in icons:
    with p.open('rb') as f:
        data=f.read(24)
    assert struct.unpack('>II',data[16:24])==(512,512),p
assert len(icons)==792,len(icons)
print('All XML, 96 ornament rasters, and 792 hardware icon rasters passed.')
