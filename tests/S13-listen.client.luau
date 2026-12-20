-- Client after 022 and 038a-safe, then zero all f2 posts on server.
-- Run again to read the result after capture.
local p=game.Players.LocalPlayer
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local mix=game.SoundService.OverbuildMix
if mix:GetAttribute("S13Log") then return mix:GetAttribute("S13Log") end
local r=game.ReplicatedStorage.Recovery
local log={}
local start=time()
local function mark(label)
    table.insert(log,string.format("%.3f %s",time()-start,label))
    mix:SetAttribute("S13Log",table.concat(log,", "))
end
local counts={}
for _,name in {"Salvage","Rebuild"} do
    local voice=assert(mix:FindFirstChild(name),name)
    assert(voice.IsReady and voice.Wire.TargetInstance==mix.Effects)
    counts[name]=0
    voice:GetPropertyChangedSignal("IsPlaying"):Connect(function()
        if voice.IsPlaying then counts[name]+=1 end
        mark(name..(voice.IsPlaying and " on" or " off"))
    end)
end
assert(plot:GetAttribute("SalvageDue")==30)
local cash=p:GetAttribute("Cash")
local function run()
    start=time()
    mark("claim")
    assert(r:InvokeServer("Claim").amount==30)
    task.wait(.8)
    assert(r:InvokeServer("Claim").code=="EMPTY")
    mark("empty")
    task.wait(.9)
    local q=r:InvokeServer("Quote",2)
    assert(q.price==120)
    mark("restore")
    assert(r:InvokeServer("Restore",2,q.revision).charged==120)
    task.wait(.9)
    assert(r:InvokeServer("Restore",2,q.revision).code=="STALE")
    mark("stale")
    task.wait(.7)
    assert(counts.Salvage==1 and counts.Rebuild==1)
    assert(not mix.Salvage.IsPlaying and not mix.Rebuild.IsPlaying)
    assert(p:GetAttribute("Cash")==cash-90 and plot:GetAttribute("Power")==2)
    mark("PASS "..p:GetAttribute("Cash"))
end
task.delay(8,run)
return "armed"
