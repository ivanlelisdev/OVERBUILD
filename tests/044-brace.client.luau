local id=game.Players.LocalPlayer:GetAttribute("PlotId")
local plot=workspace.Plots[id]
local code=game.ReplicatedStorage.BraceBay:InvokeServer(id,1,plot:GetAttribute("SupportRevision"))
assert(code=="BRACED",code)
return code
