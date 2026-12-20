-- Run before and after 042b-stack. Observe actual client parts, not just remote delivery.
local id = game.Players.LocalPlayer:GetAttribute("PlotId")
local plot = workspace.Plots[id]
if plot:GetAttribute("ObservedDrops") then
    local trace = plot:GetAttribute("ObservedDrops")
    assert(trace=="f2f1",trace)
    assert(not workspace:FindFirstChild("Drop_"..id.."_2"))
    return trace
end
plot:SetAttribute("ObservedDrops","")
local connection
connection = workspace.ChildAdded:Connect(function(group)
    if not group.Name:match("^Drop_") then return end
    local parts = group:GetChildren()
    local slab = parts[1]
    assert(#parts==1 and slab.Anchored and not slab.CanCollide and not slab.CanTouch and not slab.CanQuery)
    local y = slab.Position.Y
    task.wait(.16)
    assert(slab.Position.Y < y and slab.CFrame.UpVector.Y==1)
    plot:SetAttribute("ObservedDrops",plot:GetAttribute("ObservedDrops")..slab.Name)
    if slab.Name=="f1" then connection:Disconnect() end
end)
return "armed"
