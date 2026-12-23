local p=game.Players.LocalPlayer
local plot=workspace.Plots[p:GetAttribute("PlotId")]
assert(p:GetAttribute("Cash")==480 and plot:GetAttribute("SalvageDue")==30)
assert(p:GetAttribute("HankLessons")==8 and p:GetAttribute("SiteTitle")=="Site graduate")
local receipt=p:GetAttribute("GraduateReceipt")
assert(receipt=="00000000-0000-4000-8000-000000000056")
assert(game.ReplicatedStorage.HankPractice:InvokeServer("Resume").receipt==receipt)
assert(plot.f1:GetAttribute("Finish")=="industrial")
assert(plot.f2.Deck.Deck:FindFirstChild("Vacant_ne"))
local r=game.ReplicatedStorage.Recovery
assert(r:InvokeServer("Claim").amount==30)
assert(r:InvokeServer("Claim").code=="EMPTY")
return "PASS graduate, missing post, industrial finish, one claim"
