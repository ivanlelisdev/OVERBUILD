-- Fresh solo Play. Client 022-foundation, 038a-safe, then Server 038a-risk. Run on Client.
local m=game.SoundService.OverbuildMix
local s=m.ConstructionScore
local id=game.Players.LocalPlayer:GetAttribute("PlotId")
local plot=workspace.Plots[id]
local r=game.ReplicatedStorage
local out={}
local function sample()
 local a=Instance.new("AudioAnalyzer",s)
 local w=Instance.new("Wire",a)
 w.SourceInstance,w.TargetInstance=m.Music,a
 local peak=0
 for i=1,15 do task.wait(.03) peak=math.max(peak,a.PeakLevel) end
 a:Destroy()
 table.insert(out,{s:GetAttribute("State"),plot:GetAttribute("PeakUtilization"),peak,s.Normal.TimePosition,s.Confirmed.TimePosition})
end
local q=r.PreviewFloor:InvokeServer(id,3,"generator")
sample()
assert(r.CommitFloor:InvokeServer("stress",id,3,120,nil,"generator",q.token).code=="COMMITTED")
task.wait(.7)
sample()
for i=1,5 do
 local result=r.BraceBay:InvokeServer(id,1,plot:GetAttribute("SupportRevision"))
 if result~="STALE" then assert(result=="BRACED",result) break end
 task.wait(.04)
end
task.wait(1.4)
sample()
assert(out[1][1]=="Normal" and out[2][1]=="Confirmed" and out[3][1]=="Normal")
for _,row in out do
    assert(row[3]>0 and math.abs(row[4]-row[5])<.05)
end
return out
