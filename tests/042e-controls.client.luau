-- Client after 042d-use, before 042e-inventory.
local id = game.Players.LocalPlayer:GetAttribute("PlotId")
local plot = workspace.Plots[id]
assert(game.ReplicatedStorage.SetResidenceOpen:InvokeServer(id,3,true)=="DISCONNECTED")
assert(game.ReplicatedStorage.SetGeneratorEnabled:InvokeServer(id,4,true)=="DISCONNECTED")
assert(plot:GetAttribute("OperatingFloorCount")==2 and plot:GetAttribute("FloorCount")==4)
return "PASS detached controls refused"
