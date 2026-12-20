-- Client after 022 and 038a-safe. Run again after scheduled server test.
local bus=game.SoundService.OverbuildMix.Collapse
if bus:GetAttribute("Trace") then
    local trace=bus:GetAttribute("Trace")
    assert(trace:match("Bay.Fracture.*Bay.Impact.*Bay.Settle.*Tower.Fracture.*Tower.Impact.*Tower.Rumble.*Tower.Settle") and not trace:find("Bay.Rumble"),trace)
    return trace
end
local cam=workspace.CurrentCamera
cam.CameraType=Enum.CameraType.Scriptable
cam.CFrame=CFrame.lookAt(Vector3.new(-22,22,-21),Vector3.new(-36,17,-40))
local meter=Instance.new("AudioAnalyzer",bus)
local wire=Instance.new("Wire",meter)
wire.SourceInstance,wire.TargetInstance=bus,meter
local start=time()
local trace=""
local function monitor(clip)
    assert(clip.IsReady)
    clip:GetPropertyChangedSignal("IsPlaying"):Connect(function()
        if clip.IsPlaying then
            trace..=string.format("%s.%s %.2f ",bus:GetAttribute("Scale"),clip.Name,time()-start)
            bus:SetAttribute("Trace",trace)
        end
    end)
end
for _,v in bus:GetChildren() do if v:IsA("AudioPlayer") then monitor(v) end end
task.spawn(function()
    local peak=0
    while time()-start<25 do peak=math.max(peak,meter.PeakLevel) bus:SetAttribute("Peak",peak) task.wait() end
end)
return "armed"
