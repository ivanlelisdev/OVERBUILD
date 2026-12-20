-- Solo client before 041i-wear on Server. Observe q.S08Muted after the break.
local p=game.Players.LocalPlayer
local q=p.PlayerGui.QuickBuild
local mix=game.SoundService.OverbuildMix
local saved=mix.Warnings.Volume
local meter=Instance.new("AudioAnalyzer",q)
local wire=Instance.new("Wire",meter)
wire.SourceInstance,wire.TargetInstance=mix.Warnings,meter
mix.Warnings.Volume=0
local function measure()
    local peak=0
    local lowest=1
    for i=1,30 do
        task.wait(.035)
        peak=math.max(peak,meter.PeakLevel)
        lowest=math.min(lowest,mix.Machinery.Volume)
    end
    local bar=p.PlayerGui.ExplorationHUD.Bar
    local ok=bar.StabilityTitle.Text=="F1 SE / OVERLOAD" and bar.Stability.Text=="Post lost · Inspect"
        and bar.StabilityTitle.TextFits and bar.Stability.TextFits and peak<.0001 and lowest==1
    meter:Destroy()
    mix.Warnings.Volume=saved
    q:SetAttribute("S08Muted",game.HttpService:JSONEncode({passed=ok,peak=peak,minimum=lowest}))
end
workspace.Plots[p:GetAttribute("PlotId")]:GetAttributeChangedSignal("FirstBrokenPost"):Once(measure)
return "Ready for 041i-wear"
