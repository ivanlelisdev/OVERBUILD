-- Run after three offices and Hank’s rent review, once the latest rent receipt settles.
local p=game.Players.LocalPlayer
local g=p.PlayerGui
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local shift=g.FirstShift
assert(shift:GetAttribute("Completed") and not shift.Dialogue.Visible and not shift.Talk.Visible)
assert(plot:GetAttribute("OperatingFloorCount")==3 and p:GetAttribute("TitleCount")==1)
assert(not g.ExplorationHUD.Bar:GetAttribute("ShiftAction"))
assert(p:GetAttribute("Cash")==game.HttpService:JSONDecode(p:GetAttribute("RentReceipt")).balance)
return "PASS: three operating floors, one title, last receipt reconciled"
