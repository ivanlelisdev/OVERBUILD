-- Solo Client. See docs/visual-prototypes/055h for setup and timing.
local p=game.Players.LocalPlayer
local id=p:GetAttribute("PlotId")
local plot=workspace.Plots[id]
local r=game.ReplicatedStorage
local api=assert(r:FindFirstChild("Intervention"))
local function call(action,kind,target,token)
    return api:InvokeServer(action,id,kind,target,token)
end
local before=p:GetAttribute("Cash")
local result=call("Quote","Repair","f3/sw")
assert(result.code=="DISCONNECTED",result.code)
assert(plot:GetAttribute("OperatingFloorCount")==2 and p:GetAttribute("Cash")==before)
return result.code
