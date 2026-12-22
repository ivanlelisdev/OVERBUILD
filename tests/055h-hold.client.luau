-- Run immediately after the intervention. Check 20 further seconds beyond expiry.
local p=game.Players.LocalPlayer
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local bay=plot.f1
local endAt=bay:GetAttribute("BraceExpiresAt") or workspace:GetServerTimeNow()
local function check()
    assert(not bay:GetAttribute("BraceStartedAt"))
    assert(plot:GetAttribute("SolverVerified") and not plot:GetAttribute("PredictsDamage"))
    assert(plot:GetAttribute("OperatingFloorCount")==5 and not plot:GetAttribute("FirstBrokenPost"))
    local expected=plot:GetAttribute("ExpectedPeak")
    local actual=plot:GetAttribute("PeakUtilization")
    assert(expected and math.abs(actual-expected)<.0001 and actual<1,actual)
    return actual
end
task.spawn(function()
    task.wait(math.max(0,endAt-workspace:GetServerTimeNow())+.5)
    local peak=check()
    local start=time()
    repeat task.wait(.2) check() until time()-start>=20
    plot:SetAttribute("VerifiedAfter",peak)
    plot:SetAttribute("CheckedSeconds",time()-start)
end)
return endAt-workspace:GetServerTimeNow()
