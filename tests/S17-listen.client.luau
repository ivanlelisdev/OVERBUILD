-- Fresh Client after 022 and 038a-safe. Arm BEFORE cutting F2. Read again after 12 s.
local p=game.Players.LocalPlayer
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local s=game.SoundService.OverbuildMix.ConstructionScore
local cue=assert(s:FindFirstChild("Settle"),"missing S17")
if s:GetAttribute("Trial17") then return s:GetAttribute("Trial17") end
assert(cue.IsReady and not cue.Looping and not cue.IsPlaying)
local r=game.ReplicatedStorage.Recovery
local starts,peak=0,0
local a=Instance.new("AudioAnalyzer",s)
local w=Instance.new("Wire",a)
w.SourceInstance,w.TargetInstance=cue,a
local log={}
local start=time()
local function mark(label)
    table.insert(log,string.format("%.3f %s",time()-start,label))
    s:SetAttribute("Trial17",table.concat(log,", "))
end
cue:GetPropertyChangedSignal("IsPlaying"):Connect(function()
    if cue.IsPlaying then starts+=1 mark("start") end
end)
task.spawn(function()
    repeat task.wait() until plot:GetAttribute("SalvageDue")==30
    start=time()
    local pos=s.Normal.TimePosition
    mark("drop")
    task.wait(2.5)
    assert(starts==0 and s:GetAttribute("State")=="Critical")
    assert(r:InvokeServer("Claim").amount==30)
    mark("paid")
    assert(r:InvokeServer("Claim").code=="EMPTY")
    local untilTime=time()+5.6
    repeat task.wait() peak=math.max(peak,a.PeakLevel) until time()>untilTime
    assert(starts==1 and peak>0 and not cue.IsPlaying)
    assert(math.abs((s.Normal.TimePosition-pos)%115.2-(time()-start))<.15)
    assert(s:GetAttribute("State")=="Critical" and math.abs(s.Critical.Volume-.36)<.01)
    local q=r:InvokeServer("Quote",2)
    assert(r:InvokeServer("Restore",2,q.revision).charged==120)
    task.wait(1.6)
    assert(starts==1 and p:GetAttribute("Cash")==390 and s:GetAttribute("State")=="Normal")
    mark(string.format("PASS %.4f",peak))
    a:Destroy()
end)
return "armed"
