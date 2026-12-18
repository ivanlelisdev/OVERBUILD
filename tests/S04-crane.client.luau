-- Fresh solo Studio client after tests/022-foundation.client.luau.
local cam=workspace.CurrentCamera
cam.CameraType=Enum.CameraType.Scriptable
cam.CFrame=CFrame.lookAt(Vector3.new(-23,9,-12),Vector3.new(-36,4,-30))
local rig=workspace.PlotCrane
local folder=rig.CraneAudio
local prompt=workspace.Plots["plot-1"].Deck.FoundationSite.PreviewPrompt
task.wait(.4)
local meter = Instance.new("AudioAnalyzer", folder)
local wire = Instance.new("Wire", meter)
wire.SourceInstance = game.SoundService.OverbuildMix.Master
wire.TargetInstance = meter
local log = {}
local function toggle()
    assert(prompt.Enabled)
    prompt:InputHoldBegin()
    prompt:InputHoldEnd()
    task.wait(.08)
end
local function observe(label, duration, silent)
    local peak, start = 0, time()
    repeat
        task.wait()
        local voices = 0
        for _, p in {folder.Ratchet, folder.Motor, folder.Brake} do
            if p.IsPlaying then voices += 1 end
        end
        assert(voices <= 1 and (not silent or voices == 0), label)
        peak = math.max(peak, meter.PeakLevel)
    until time() - start >= duration
    table.insert(log, {label, rig:GetAttribute("State"), peak})
    assert(if silent then peak == 0 else peak > 0, label .. " " .. peak)
end
for cycle = 1, 2 do
    toggle()
    assert(folder.Ratchet.IsPlaying)
    observe("start", .23, false)
    task.wait(.12)
    assert(folder.Motor.IsPlaying)
    observe("motor", .85, false)
    if cycle == 2 then
        task.wait(1.5)
        assert(folder.Motor.IsPlaying)
        observe("loop", .4, false)
        local deadline = time() + 2
        repeat task.wait() until rig:GetAttribute("State") == "Seated" or time() > deadline
        assert(folder.Brake.IsPlaying and not folder.Motor.IsPlaying)
        observe("brake", .28, false)
    end
    toggle()
    assert(rig:GetAttribute("State") == "Returning")
    assert(not folder.Motor.IsPlaying and not folder.Brake.IsPlaying)
    task.wait(.25)
    observe("cancel", .5, true)
    task.wait(3)
    assert(rig:GetAttribute("State") == "Idle")
    observe("idle", .3, true)
    assert(not rig:FindFirstChild("Payload") and game.Players.LocalPlayer:GetAttribute("Cash")==720)
end
meter:Destroy()
cam.CameraType=Enum.CameraType.Custom
return game:GetService("HttpService"):JSONEncode(log)
