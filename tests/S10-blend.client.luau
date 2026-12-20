-- Client after 022 and 035g-setup. Re-run to read the event log.
local bus=game.SoundService.OverbuildMix.Island
if bus:GetAttribute("Log") then return bus:GetAttribute("Log") end
local plot=workspace.Plots[game.Players.LocalPlayer:GetAttribute("PlotId")]
local cam=workspace.CurrentCamera
local center=plot.f1.Deck.Deck.Position
local regions={bus.Shore,bus.Worksite,bus.Interior}
local function test()
    local count=0
    for _,v in bus:GetChildren() do if v:IsA("AudioPlayer") then count+=1 end end
    assert(count==3)
    local log={}
    local meter=Instance.new("AudioAnalyzer",bus)
    local wire=Instance.new("Wire",meter)
    wire.SourceInstance,wire.TargetInstance=bus,meter
    cam.CameraType=Enum.CameraType.Scriptable
    for _,index in {1,2,3,1} do
        local point=({Vector3.new(-90,6,-36),center+Vector3.new(0,3,16),center+Vector3.yAxis*4})[index]
        cam.CFrame=CFrame.lookAt(point,point-Vector3.zAxis)
        local peak,step=0,0
        local start=time()
        local previous={}
        repeat
            for _,clip in regions do
                assert(clip.IsPlaying and clip.Looping and clip.IsReady)
                step=math.max(step,math.abs(clip.Volume-(previous[clip] or clip.Volume)))
                previous[clip]=clip.Volume
            end
            if time()-start>1 then peak=math.max(peak,meter.PeakLevel) end
            task.wait()
        until time()-start>=2.5
        assert(regions[index].Volume>.1 and step<.08 and peak>0,regions[index].Name.." "..peak.." "..step)
        table.insert(log,string.format("%s %.5f step %.3f",regions[index].Name,peak,step))
    end
    meter:Destroy()
    return table.concat(log,", ")
end
task.delay(6,function()
    local ok,result=pcall(test)
    cam.CameraType=Enum.CameraType.Custom
    bus:SetAttribute("Log",tostring(ok).." "..tostring(result))
end)
return "armed"
