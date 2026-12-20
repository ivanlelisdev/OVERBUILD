-- Server after 042f-neighbor and arming 042f-cross. Watch the receiving plot throughout.
local source,other = workspace.Plots["plot-1"],workspace.Plots["plot-2"]
local changes,connections = 0,{}
local function changed() changes+=1 end
local function watch(signal) table.insert(connections,signal:Connect(changed)) end
watch(other.DescendantAdded)
watch(other.DescendantRemoving)
watch(other.AttributeChanged)
for _,item in other:GetDescendants() do
    watch(item.AttributeChanged)
    if item:IsA("BasePart") then
        watch(item:GetPropertyChangedSignal("CFrame"))
        watch(item:GetPropertyChangedSignal("Transparency"))
        watch(item:GetPropertyChangedSignal("CanCollide"))
    end
end
local x = source.f1.Deck.Deck.Position.X
local function damage(east,health)
    for _,post in source.f1:GetDescendants() do
        if post.Name=="Post" and (post.Position.X>x)==east then post:SetAttribute("Health",health) end
    end
end
damage(true,0)
task.wait(.1)
damage(false,.001)
task.wait(1.5)
for _,connection in connections do connection:Disconnect() end
local history = game.ServerStorage.DropHistory:Invoke(source)
assert(#history==1 and #history[1].slabs==6 and history[1].direction.X>.99)
assert(changes==0 and #game.ServerStorage.DropHistory:Invoke(other)==0,"neighbor changed")
assert(not workspace:FindFirstChild("Drop_plot-1_1"))
return {changes=changes,watched=#connections}
