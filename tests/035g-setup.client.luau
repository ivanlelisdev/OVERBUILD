-- Solo Studio Client after 022. Buy a generator bay with no rent ticks.
local p=game.Players.LocalPlayer
local id=p:GetAttribute("PlotId")
local result=game.ReplicatedStorage.CommitFloor:InvokeServer("joint",id,1,120,nil,"generator")
assert(result.code=="COMMITTED")
local f=workspace.Plots[id]:WaitForChild("f1")
return {f.Front.SteelBay.East.Shoe:GetAttribute("SocketId"),p:GetAttribute("Cash")}
