from engine import *
ch=dict(D=[38,54,57,64],G=[43,54,59,62],F=[42,52,57,62],E=[40,55,59,62],A=[45,52,57,62],a=[45,52,55,61],B=[35,54,57,62],C=[37,52,57,61],M=[42,52,57,61],H=[47,54,57,62],X=[36,52,55,62],g=[43,53,58,62])
road='DGFGAa DCBGFDGAEa DGEDFGXGAa GDFMGGAa DFGADFGGAa DGAA'
road=road.replace(' ','')
assert len(road)==48
# Each character spans an eighth. Dash extends, dot breathes.
lines="""dab-.af- g-b.h--b a-.fd-ef g--.b-ah a--.e-ga e-.c-.va
dab-.af- e-acj--a b-.ah--f g--.d-gb a-fa-.ef d--.f-ah b-g.d--g a--.e-va
d--eg-a- c---.a-b
h--.b-af g-b.h--b g--ej--h a---.fed f--ae--d g--ab--- h--j-hg- b---a-gf e---d--- ..ec-a,--
g--ed--- f--.a-b- a--fd--- c---..ef g--b-a-g b-.hg-d- e--.d-e- c---.a,--
dab--ah- a--fe-d- g--ab--h j---h-ec h-.bf-ah l--.j-h- b--ag-f- e--gd--- a---g-e- c--e-a,--
d--af--- b---g-d- e--.d--- ..e-a,--.""".replace('a,','v').replace('b,','w').split()
p=dict(zip('vwcdefgatbhjl',[57,59,61,62,64,66,67,69,70,71,74,76,78]))
assert len(lines)==48
if __name__=='__main__':
 lead=[];wood=[];bed=[];bass=[];bow=[];beat=[];steel=[];skip=[];harp=[]
 for i,(k,line) in enumerate(zip(road,lines)):
  r,x,y,z=ch[k]; t=i*4
  arc=[0,3,6,2][i%4]+(7 if 34<=i<41 else -5 if 26<=i<34 else 0)
  active=2<=i<26 or 34<=i<44
  voice=wood if i in [3,4,10,11,12,13,20,21,22,23,40,41] or 26<=i<32 else lead
  for j,s in enumerate(line):
   if s in p:
    n=1+len(line[j+1:])-len(line[j+1:].lstrip('-'))
    assert j+n<=8,(i,line)
    voice.append((t+j*.5+[.009,.018,0,.012][j%4],p[s],n*.5*(.99 if voice is wood else (.62 if n<3 else .89)),[67,59,76,63,69,58,65,55][j]+arc))
  for j,q in enumerate([x,y,z]):
   start=([0,.54,1.52],[.02,.07,.11],[0,1,1.53],[.51,.56,.63])[i%4][j]
   bed.append((t+start,q,(1.25 if active else 3.78-start),46+arc-j*2))
  if active or i<2:
   for u,q in [(.54,y),(1.55,z),(3.53,x)] if i%2==0 else [(.55,z),(2.04,x),(2.55,y)]:
    if i%4!=3 or u<2:skip.append((t+u,q,.24,58+arc))
   if i%4 in (1,2) or i in (0,34):
    for j,q in enumerate([x,y,z,y+12] if i%2 else [z,y+12,z,x]):
     harp.append((t+2.03+.48*j,q,.64,51+arc-2*j))
  if not active:bed.append((t+.014,r,3.4,55+arc))
  else:
   bass.append((t+.008,max(36,r) if r>=36 else 47,.66,69+arc))
   if i%4!=3:bass.append((t+[2.48,2,1.52][i%3],r+7 if k in "DGEB" else y-12,.43,53+arc))
   for j,q,v in [(0,36,61),(1.03,38,35),(2.52,42,39),(3.04,40,43),(.51,42,32),(1.54,42,37),(3.53,42,32)]:
    if i%4!=3 or j<2:beat.append((t+j,q,.23,v+arc))
  if 12<=i<26 or 30<=i<45 or i in [1,2,3]:
   for j,q in enumerate([x,z,y+12] if 16<=i<24 or 34<=i<42 else [x,z]):
    bow.append((t+.025*j,q,4.04 if i<44 else 3.5,48+arc+j*3))
  if i in [0,6,34,44]:
   for j,q in enumerate([62,69,71]):steel.append((t+.5*j,q,[.21,.25,1.45][j],44+8*j))
  if i in [7,15,17,19,25,35,37,39,43]:
   for j,q in enumerate([z,y,x]):steel.append((t+2.25+j*.51,q+12,.36,45-j*4))
  if i in [16,18,34,36,38]:
   wood.extend([(t+.24,x,1.65,54),(t+1.88,y,1.95,59)])
 mix=0
 for args in [('Skip',skip,'vsco',45,-30,.19,95,.09),('Harp',harp,'vcsl',46,-31,-.25,140),('Theme',lead,'vcsl',0,-24,-.07,110),('Reed',wood,'vsco',71,-26,.2,145),('Grand',bed,'vcsl',0,-28,.05,49),('Footing',bass,'vsco',45,-27,0,40),('Sky',bow,'vsco',48,-33,-.15,112),('Brush',beat,'brush',40,-35,0,53,.045),('Alloy',steel,'vcsl',11,-35,-.27,220)]:
  mix+=render(*args)
 gain=.68/abs(mix).max()
 Path('gain.txt').write_text(str(gain))
 title='S15-Rivet-Line-Reimagined'
 write(title,mix*gain)
 measure(title)
 with wave.open(title+'.wav') as src,wave.open('S15-Loop-Verification.wav','wb') as dst:
  dst.setparams(src.getparams());dst.writeframes(src.readframes(N)*3)
