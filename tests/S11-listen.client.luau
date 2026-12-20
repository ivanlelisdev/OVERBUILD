-- Solo Client after 022 and 038a-safe. Read again after 044-gust.
local mix=game.SoundService.OverbuildMix
local wind=mix.Wind
local plot=workspace.Plots[game.Players.LocalPlayer:GetAttribute("PlotId")]
if wind:GetAttribute("Samples") then
    local result=wind:GetAttribute("Samples")
    assert(result:find("PASS"),result)
    return result
end
local anchor=workspace.Terrain.GustDirection
local cam=workspace.CurrentCamera
local function run()
    cam.CameraType=Enum.CameraType.Scriptable
    cam.CFrame=CFrame.lookAt(Vector3.new(-36,18,-8),Vector3.new(-36,18,-40))
    local deadline=time()+30
    local log={}
    for _,sign in {1,-1} do
        repeat task.wait() until plot:GetAttribute("WindForecast") or time()>deadline
        task.wait(.5)
        assert(not wind.IsPlaying and mix.Island.Volume==1,"forecast must be quiet")
        local function waitFor(n)
            repeat task.wait() until (plot:GetAttribute("WindPush") or Vector2.zero).X*sign>n or time()>deadline
            task.wait(.12)
            assert(wind.IsPlaying and wind.IsReady)
            local side=(anchor.WorldPosition-cam.CFrame.Position):Dot(cam.CFrame.RightVector)
            assert(side*sign>13.9,tostring(side))
            return wind.Volume
        end
        local low=waitFor(1)
        local peak=waitFor(12)
        assert(peak>low and mix.Island.Volume<1)
        table.insert(log,string.format("%d %.3f to %.3f",sign,low,peak))
        repeat task.wait() until not plot:GetAttribute("WindPush") or time()>deadline
    end
    task.wait(.7)
    assert(mix.Island.Volume==1 and wind.Volume==0 and not wind.IsPlaying)
    return "PASS "..table.concat(log,", ")
end
task.defer(function()
    local ok,result=pcall(run)
    cam.CameraType=Enum.CameraType.Custom
    wind:SetAttribute("Samples",tostring(result))
end)
return "armed"
