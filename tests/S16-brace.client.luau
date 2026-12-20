-- Client after 022, 038a-safe and 038a-risk.server in fresh Play.
local m=game.SoundService.OverbuildMix
local s=m.ConstructionScore
if s:GetAttribute("Trial16") then return s:GetAttribute("Trial16") end
local p=game.Players.LocalPlayer
local id=p:GetAttribute("PlotId")
local plot=workspace.Plots[id]
local r=game.ReplicatedStorage
local function probe(v)
    local a=Instance.new("AudioAnalyzer",s)
    local w=Instance.new("Wire",a)
    w.SourceInstance,w.TargetInstance=v,a
    return a
end
local lead,low=probe(s.Pluck),probe(s.Tension)
local function sample(seconds)
    local untilTime=time()+seconds
    local a,b=0,0
    repeat
        task.wait()
        a,b=math.max(a,lead.PeakLevel),math.max(b,low.PeakLevel)
    until time()>untilTime
    return a,b
end
local t=time()
local log={}
local function mark(label)
    table.insert(log,string.format("%.2f tick%d %.3f %s",time()-t,s:GetAttribute("Tick"),plot:GetAttribute("PeakUtilization"),label))
    s:SetAttribute("Trial16",table.concat(log," / "))
end
local function run()
    t=time()
    local start=s:GetAttribute("Tick")
    local q=r.PreviewFloor:InvokeServer(id,3,"generator")
    assert(q.risky)
    local _,quiet=sample(1.5)
    assert(quiet==0 and not s:GetAttribute("Danger"))
    mark("preview")
    assert(r.CommitFloor:InvokeServer("stress",id,3,120,nil,"generator",q.token).code=="COMMITTED")
    task.wait(.9)
    assert(s:GetAttribute("Danger"))
    local a,b=sample(2.6)
    mark(string.format("danger %.4f %.4f",a,b))
    assert(a==0 and b>0)
    local result
    for attempt=1,5 do
        result=r.BraceBay:InvokeServer(id,1,plot:GetAttribute("SupportRevision"))
        if result~="STALE" then break end
        task.wait(.04)
    end
    assert(result=="BRACED",result)
    task.wait(1.4)
    assert(not s:GetAttribute("Danger"))
    mark("release")
    a,b=sample(3)
    assert(a>0 and b==0 and p:GetAttribute("Cash")==360)
    assert(math.abs(s:GetAttribute("Tick")-start-(time()-t)/.3)<1.1)
    mark(string.format("PASS %.4f %.4f",a,b))
end
task.delay(7,run)
return "armed"
