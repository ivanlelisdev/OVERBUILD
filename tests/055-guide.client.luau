-- Client observer only. Use a fresh one-office run. See 055 README for the separate human gate.
local player = game.Players.LocalPlayer
local gui = player.PlayerGui
local bar = gui.ExplorationHUD.Bar
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local rent = bar:GetAttribute("RentSeconds")
local shown = bar:GetAttribute("RiskShownSeconds")
local brace = bar:GetAttribute("BraceSeconds")
assert(bar.Objective.TextFits and bar.ObjectiveTitle.TextFits)
if not plot:FindFirstChild("Foundation") then
    assert(gui.QuickBuild.PlaceFoundation.Visible and not rent and not shown and not brace)
    return "PASS start"
end
assert(not gui.QuickBuild.PlaceFoundation.Visible)
if not rent then
    assert(not player:GetAttribute("FirstRent") and not brace)
    return "PASS waiting"
end
assert(player:GetAttribute("FirstRent")==12 and plot.f1:GetAttribute("WeightWU")==10)
if not shown then
    assert(bar.Objective.Text=="Inspect the weakest bay")
    return "PASS first rent"
end
if not brace then
    assert(gui.QuickBuild.BayInspection.Visible and bar.ObjectiveTitle.Text:find("100%%"))
    return "PASS risk displayed"
end
assert(rent<shown and shown<brace)
assert(plot.f1:GetAttribute("BraceExpiresAt")>workspace:GetServerTimeNow())
assert(bar.ObjectiveTitle.Text=="FIRST BUILD COMPLETE")
return string.format("PASS rent %.2f, risk display %.2f, brace %.2f",rent,shown,brace)
