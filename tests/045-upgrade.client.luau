-- Second trial only, after 045-build.
local id=game.Players.LocalPlayer:GetAttribute("PlotId")
local receipt=game.ReplicatedStorage.UpgradeFooting:InvokeServer("damper045",id,80)
assert(receipt.code=="COMMITTED",receipt.code)
return receipt.socketCapacityWU
