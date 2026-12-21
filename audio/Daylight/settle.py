"""Render in a scratch folder beside a copy of engine.py."""
import engine as e
import numpy as np

# Use the existing Daylight instrument chain with a short, non-looping tail.
e.N = 8 * 26460
harp = [(0.12,71,.68,54),(.63,69,1.35,50),(2.07,66,1.52,46),
        (3.12,64,.8,42),(4.04,62,2.1,39)]
piano = [(0,50,3.5,42),(.055,57,3.1,37),(1.58,62,1.9,32),
         (2.02,66,.92,40),(3.04,64,.85,38),(4,50,2.45,34),
         (4.045,57,2.3,30),(4.09,62,2.15,36)]
mix = (e.render('ReturnHarp',harp,'vcsl',46,-25,-.14,120,.20,loop=False)
       + e.render('ReturnPiano',piano,'vcsl',0,-28,.12,65,.17,loop=False))
mix *= min(1.,.55/np.max(abs(mix)))
mix[-33075:] *= np.linspace(1,0,33075)[:,None]**2
e.write('Settle',mix)
e.measure('Settle')
for ext,options in [('ogg',['-c:a','libvorbis','-q:a','6']),('flac',[]),('mp3',['-q:a','2'])]:
    e.sp.run([e.ff,'-y','-v','error','-i','Settle.wav',*options,'Settle.'+ext],check=True)
