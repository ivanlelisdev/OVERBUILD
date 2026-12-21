import numpy as np, subprocess as sp, json, struct, wave
from pathlib import Path
m=Path.home()/'.music-skill'
cfg=json.loads((m/'banks.json').read_text())
ff=cfg['ffmpeg']['path']
R=44100
N=192*26460
def vl(n):
 a=[n%128]
 while n>=128:
  n>>=7
  a.insert(0,128+n%128)
 return bytes(a)
def chunk(k,b):return k+struct.pack('>I',len(b))+b
def write(name,x):
 assert np.isfinite(x).all() and abs(x).max()<.98
 with wave.open(name+'.wav','wb') as f:
  f.setparams((2,2,R,0,'NONE',''))
  f.writeframes(np.rint(x*32767).astype('<i2').tobytes())
def load(name):
 with wave.open(name+'.wav') as f:
  assert f.getframerate()==R and f.getnchannels()==2 and f.getnframes()==N
  return np.frombuffer(f.readframes(N),'<i2').reshape(-1,2).astype('f')/32767
def render(name,notes,bank,patch,level,pan,hp,wet=.16,*,loop=True):
 c=9 if bank=='brush' else 0
 b=bytes.fromhex('00ff51030927c0')+(bytes([0,176,0,1]) if name=="Skip" else b"")+bytes([0,192+c,patch])
 events=[]
 for t,p,l,v in notes:
  assert 0<=t<192 and 0<v<128
  for pos,vel in [(t,v),(t+l,0)]:events.append((round(pos*960),vel,p))
 last=0
 for pos,v,p in sorted(events):
  b+=vl(pos-last)+bytes([144+c,p,v]);last=pos
 b+=vl((200 if loop else 10)*960-last)+b'\xff/\0'
 Path(name+'.mid').write_bytes(chunk(b'MThd',struct.pack('>HHH',0,1,960))+chunk(b'MTrk',b))
 sf=cfg['soundfont']['path'] if c else str(next((m/'runtime/build').glob(bank+'-b*.sf2')))
 sp.run([cfg['fluidsynth']['path'],'-ni','-q','-r',str(R),'-g','.36','-C','0','-R','1','-o','synth.reverb.room-size=0.54','-o','synth.reverb.level='+str(wet),'-F','temp.wav','-O','float',sf,name+'.mid'],check=True)
 raw=sp.check_output([ff,'-v','error','-i','temp.wav','-af',f'highpass=f={hp},lowpass=f=10500','-f','f32le','-'])
 y=np.frombuffer(raw,'f').reshape(-1,2)
 x=y[:N].copy()
 if loop: x[:len(y)-N]+=y[N:]
 x*=np.array([1-pan,1+pan])
 rms=np.sqrt((x.reshape(-1,26460*2)**2).mean(1))
 x*=10**(level/20)/np.percentile(rms[rms>rms.max()*.1],75)
 print(name,len(notes),round(abs(x).max(),3),flush=True)
 write(name,x)
 Path('temp.wav').unlink()
 return x
def measure(name):
 x=load(name)
 print(name,'peak, mono delta dB, seam step, max step',abs(x).max(),20*np.log10(x.mean(1).std()/x.std()),abs(x[0]-x[-1]).max(),abs(np.diff(x,axis=0)).max())
 log=sp.run([ff,'-i',name+'.wav','-af','ebur128=peak=true:framelog=verbose','-f','null','-'],capture_output=True,text=True,check=True).stderr
 print(log.split('Summary:')[-1][-650:])
