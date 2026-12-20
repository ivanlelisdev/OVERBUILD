-- Solo Client after 022 and 038a-safe. Test presentation only.
local p = game.Players.LocalPlayer
local plot = workspace.Plots[p:GetAttribute("PlotId")]
local bay = plot.f1
local post = bay.Front.SteelBay.East.Post
local voice = p.PlayerGui.QuickBuild.Strain
assert(voice.IsReady and not voice.IsPlaying)
local starts = 0
local watch = voice:GetPropertyChangedSignal("IsPlaying"):Connect(function()
    if voice.IsPlaying then starts += 1 end
end)
local function step(r, expected)
    post:SetAttribute("Utilization", r)
    bay:SetAttribute("PeakUtilization", r)
    plot:SetAttribute("PeakUtilization", r)
    task.wait(.18)
    assert(starts == expected, r.." starts "..starts)
    if expected > 0 then
        local emitter = assert(post:FindFirstChildOfClass("AudioEmitter"))
        assert(emitter.AudioInteractionGroup=="OverbuildStrain")
    end
end
step(.79,0)
step(.8,1)
task.wait(.8)
step(.79,1)
step(.81,1)
step(.95,2)
task.wait(.8)
step(.94,2)
step(.96,2)
step(1,2)
step(1.01,3)
task.wait(.8)
step(.76,3)
step(1.02,4)
task.wait(.8)
step(.375,4)
watch:Disconnect()
assert(not voice.IsPlaying)
return "PASS four starts, no chatter, one cue for a multi-band jump"
