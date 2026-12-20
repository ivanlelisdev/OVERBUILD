-- Run before and after 042c-mirror with matching sign.
local sign = 1
local plot = workspace.Plots[game.Players.LocalPlayer:GetAttribute("PlotId")]
local x = plot.f2.Deck.Deck.Position.X
if plot:GetAttribute("DropSequence") then
    local tilt = plot:GetAttribute("ObservedTilt")
    local travel = plot:GetAttribute("ObservedTravel")
    assert(tilt and tilt*sign>.1 and travel*sign>1,"wrong rendered direction")
    assert(not workspace:FindFirstChild("Drop_"..plot.Name.."_1"))
    return {tilt=tilt,travel=travel}
end
local connection
connection = workspace.ChildAdded:Connect(function(group)
    if group.Name~="Drop_"..plot.Name.."_1" then return end
    connection:Disconnect()
    local upper = group.f2
    task.wait(.4)
    assert(upper.Parent and not upper.CanCollide and not upper.CanQuery)
    assert(math.abs((upper.Position-group.f1.Position).Magnitude-10)<.01)
    plot:SetAttribute("ObservedTilt",upper.CFrame.UpVector.X)
    plot:SetAttribute("ObservedTravel",upper.Position.X-x)
end)
return "armed"
