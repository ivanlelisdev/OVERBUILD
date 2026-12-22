-- Server endpoint after the observation window. No solver writes.
local p=game.Players:GetPlayers()[1]
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local connected=0
for i=1,5 do
    local m=plot:FindFirstChild("f"..i)
    if m and m:GetAttribute("HasGroundPath") then connected+=1 end
end
local m=plot.f1
local f=plot.Foundation
return string.format("t=%.3f connected=%d peak=%.4f postPeak=%.4f footingPeak=%.4f brace=%s damage=%s firstBreak=%s",
    workspace:GetServerTimeNow()-plot:GetAttribute("DiagStart"),connected,plot:GetAttribute("PeakUtilization") or -1,
    m:GetAttribute("PeakUtilization") or -1,f:GetAttribute("PeakUtilization") or -1,
    tostring(m:GetAttribute("BraceStartedAt")),tostring(plot:GetAttribute("PredictsDamage")),tostring(plot:GetAttribute("FirstBrokenPost")))
