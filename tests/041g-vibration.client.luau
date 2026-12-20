-- Solo Client after 022 and 038a-safe. Exercise the existing 041f warning path.
local p = game.Players.LocalPlayer
local plot = workspace.Plots[p:GetAttribute("PlotId")]
local bay = plot.f1
local post = bay.Front.SteelBay.East.Post
local hum = p.Character:FindFirstChildOfClass("Humanoid")
local bar = p.PlayerGui.ExplorationHUD.Bar
local mix = game.SoundService.OverbuildMix.Master
local camera = workspace.CurrentCamera
local base, volume = hum.CameraOffset, mix.Volume
local old = p:GetAttribute("ReduceMotion")
local side = bay:GetAttribute("VulnerableSide")
local function set(r)
    post:SetAttribute("Utilization",r)
    bay:SetAttribute("PeakUtilization",r)
    plot:SetAttribute("PeakUtilization",r)
end
local function sample(reduced)
    p:SetAttribute("ReduceMotion",reduced)
    set(.375)
    task.wait(.6)
    local origin = camera.CFrame.Position
    local peak, travel = 0,0
    set(.82)
    local start = time()
    repeat
        game:GetService("RunService").RenderStepped:Wait()
        peak = math.max(peak,(hum.CameraOffset-base).Magnitude)
        travel = math.max(travel,(camera.CFrame.Position-origin).Magnitude)
    until time()-start > .65
    assert((hum.CameraOffset-base).Magnitude<.00001,"residual offset")
    assert(bar.StabilityTitle.Text=="F1 / EAST" and bar.Stability.Text=="Caution · Inspect","missing warning")
    assert(bar.Stability.TextFits and bar.StabilityTitle.TextFits)
    return {offset=peak,camera=travel}
end
mix.Volume=0
bay:SetAttribute("VulnerableSide","East")
local ok,result=pcall(function()
    local normal=sample(false)
    local reduced=sample(true)
    assert(reduced.offset==0 and reduced.camera<.001,"reduced camera moved")
    if not game.GuiService.ReducedMotionEnabled then
        assert(normal.offset>.01 and normal.offset<.1 and normal.camera>.005,"no bounded shake")
    else
        assert(normal.offset==0)
    end
    bay:SetAttribute("VulnerableSide","West")
    task.wait(.1)
    assert(bar.StabilityTitle.Text=="F1 / WEST","stale side at equal peak")
    return {normal=normal,reduced=reduced}
end)
mix.Volume=volume
p:SetAttribute("ReduceMotion",old)
bay:SetAttribute("VulnerableSide",side)
set(.375)
task.wait(.15)
assert(ok,result)
assert(bar.StabilityTitle.Text=="CURRENT STABILITY")
return result
