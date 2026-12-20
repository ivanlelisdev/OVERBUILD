-- Client after 022 and 038a-safe. Stand at Construction.Call0. Run again to read.
local m=game.SoundService.OverbuildMix
if m:GetAttribute("Trial14") then return m:GetAttribute("Trial14") end
local p=game.Players.LocalPlayer
local log,counts={},{}
local start=time()
local function mark(s)
    table.insert(log,string.format("%.3f %s",time()-start,s))
    m:SetAttribute("Trial14",table.concat(log,", "))
end
for _,clip in {m.LiftMotor,m.LiftDoor,m.LiftBell} do
    assert(clip.IsReady)
    counts[clip]=0
    clip:GetPropertyChangedSignal("IsPlaying"):Connect(function()
        if clip.IsPlaying then counts[clip]+=1 mark(clip.Name) end
    end)
end
local function ride(a,b)
    return game.ReplicatedStorage.RideLift:InvokeServer(p:GetAttribute("PlotId"),"Construction",a,b)
end
task.delay(7,function()
    start=time()
    assert(ride(0,2)=="BOARDING")
    task.wait(.2)
    local a=m.LiftMotor.PlaybackSpeed
    task.wait(.8)
    local b=m.LiftMotor.PlaybackSpeed
    task.wait(.8)
    local c=m.LiftMotor.PlaybackSpeed
    mark(string.format("%.2f/%.2f/%.2f",a,b,c))
    assert(a<b and c<b)
    task.wait(1.6)
    assert(ride(2,0)=="BOARDING")
    task.wait(.65)
    assert(game.ReplicatedStorage.Evacuate:InvokeServer())
    task.wait(1)
    assert(counts[m.LiftMotor]==2 and counts[m.LiftDoor]==1 and counts[m.LiftBell]==1)
    assert(not m.LiftMotor.IsPlaying and not p.Character.HumanoidRootPart.Anchored)
    mark("PASS")
end)
return "armed"
