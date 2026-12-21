from score import *
low=[];pulse=[];edge=[];drum=[]
for i,k in enumerate(road):
 t=i*4
 r,x,y,z=ch[k];r=max(36,r) if r!=35 else 47
 low.extend([(t,r,3.91,51+i%4*3),(t+1.53,x,2.42,45+i%3*4)])
 for j in ([0,1.51,2.5,3.51] if i%2 else [0,.76,1.51,2.51,3]):
  pulse.append((t+j,r if j in (0,1.51,3) else y-12,.29,68 if j==0 else 51+i%4*3))
 for j,q in enumerate([50,57,59] if i%4==0 else [x,y,z] if i%4!=3 else [50,51,50]):
  edge.append((t+2+j*.49,q,.39 if j<2 else .84,54+6*j))
 for j in ([0,2.52] if i%4!=3 else [0,1.5,2.51,3.52]):
  drum.append((t+j,38 if j==0 else 45,.53,58 if j==0 else 43))
gain=float(Path('gain.txt').read_text())
if __name__=='__main__':
 render('Undertow',low,'vsco',48,-27,0,47)
 render('Stress',pulse,'vsco',45,-27,-.09,55)
 render('Fracture',edge,'vsco',44,-29,.12,105)
 render('Impact',drum,'vcsl',47,-32,0,45,.09)
 base=load('S15-Rivet-Line-Reimagined')
 parts=[load(n)*gain for n in 'Theme Reed Grand Footing Sky Brush Alloy Undertow Stress Fracture Impact Skip Harp'.split()]
 def state(weights):return sum(a*w for a,w in zip(parts,weights))
 concern=state([.61,.55,.9,.75,.83,.52,.46,.54,.23,0,0,.62,.5])
 danger=state([.26,.22,.72,.43,.65,.25,.21,.83,.76,.31,.42,.27,.18])
 critical=state([.1,.08,.58,.21,.55,.12,.1,.91,.95,.86,.82,.11,.06])
 def morph(events):
  out=events[0][1].copy()
  end=0
  for start,dest,duration in events[1:]:
   a=int(start*R);b=a+int(duration*R)
   assert end<=a<b<N
   w=(.5-.5*np.cos(np.linspace(0,np.pi,b-a,dtype='f')))[:,None]
   out[a:b]+=w*(dest[a:b]-out[a:b]);out[b:]=dest[b:];end=b
  return out
 demo=morph([(0,base),(20,concern,4),(40,danger,3),(60,critical,2),(80,danger,3),(83,concern,4),(87,base,8)])
 stable=morph([(0,critical),(12,danger,3),(15,concern,4),(19,base,8)])
 rapid=morph([(0,base),(1,critical,.45),(1.45,base,1.2)])
 assert np.array_equal(rapid[3*R:],base[3*R:]) and np.array_equal(demo[95*R:],base[95*R:])
 for name,x in [('S16-Structural-Concern',concern),('Confirmed',danger),('S16-Critical-Danger',critical)]:
  write(name,x)
  measure(name)
 for name in ('S15-Rivet-Line-Reimagined','S16-Structural-Concern','Confirmed','S16-Critical-Danger'):
  sp.run([ff,'-v','error','-y','-i',name+'.wav','-c:a','libvorbis','-q:a','6',name+'.ogg'],check=True)
