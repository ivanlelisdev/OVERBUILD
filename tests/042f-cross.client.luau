-- Client before and after 042f-impact. Sample the actual cosmetic geometry at render time.
local source,neighbor = workspace.Plots["plot-1"],workspace.Plots["plot-2"]
if source:GetAttribute("DropSequence") then
    local distance = source:GetAttribute("CrossedStuds")
    assert(distance and distance>0,"no visible crossing")
    assert(not source:GetAttribute("UnsafeDrop"),"interactive or shadow-casting debris")
    assert(not workspace:FindFirstChild("Drop_plot-1_1"))
    return distance
end
local deck = neighbor.Deck
local distance = 0
local listener
listener = workspace.ChildAdded:Connect(function(group)
    if group.Name~="Drop_plot-1_1" then return end
    listener:Disconnect()
    while group.Parent do
        for _,part in group:GetChildren() do
            if not part.Anchored or part.CanCollide or part.CanTouch or part.CanQuery or part.CastShadow then
                source:SetAttribute("UnsafeDrop",true)
            end
            local point = deck.CFrame:PointToObjectSpace(part.Position)
            if math.abs(point.Z)<deck.Size.Z/2 and point.X<deck.Size.X/2 and part.Transparency<1 then
                distance = math.max(distance,point.X+deck.Size.X/2)
            end
        end
        game:GetService("RunService").PreRender:Wait()
    end
    source:SetAttribute("CrossedStuds",distance)
end)
return "armed"
