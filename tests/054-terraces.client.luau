-- Solo client after 022 and two connected glass floors. Leaves both eco-modern.
local player = game.Players.LocalPlayer
local id = player:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local remote = game.ReplicatedStorage.SetFacade
local revision = plot:GetAttribute("SupportRevision")
local readings = {}
for _,floor in {plot.f1,plot.f2} do
    readings[floor] = floor:GetAttributes()
    assert(readings[floor].Finish=="glass")
end
local function swap(floor,style)
    local level = floor:GetAttribute("Level")
    assert(remote:InvokeServer(id,level,style)=="UPDATED")
    task.wait(.4)
    assert(remote:InvokeServer(id,level,style)=="UNCHANGED")
    assert(floor:GetAttribute("Finish")==style)
    assert(plot:GetAttribute("SupportRevision")==revision)
    for model,attrs in readings do
        for key,value in attrs do
            if key~="Finish" then assert(model:GetAttribute(key)==value,key) end
        end
    end
    local trim = floor:FindFirstChild("EcoTerrace")
    if style~="eco-modern" then assert(not trim) return end
    assert(trim and #trim:GetChildren()==22)
    local ledge = trim.Ledge
    local deck = floor.Deck.Deck
    local offset = deck.CFrame:PointToObjectSpace(ledge.Position)
    assert(math.abs(offset.X)<.001 and math.abs(offset.Z-ledge.Size.Z/2-17.36)<.001)
    assert(math.abs(offset.Y+(ledge.Size.Y-deck.Size.Y)/2)<.001)
    assert(math.abs(ledge.Size.X-4*4.8)<.001)
    for _,part in trim:GetChildren() do
        assert(part.Anchored and part.Massless and not part.CanCollide and not part.CanTouch and not part.CanQuery)
        for _,other in workspace:GetPartsInPart(part) do
            assert(not other:IsDescendantOf(floor),part.Name.." overlaps "..other.Name)
        end
    end
end
assert(remote:InvokeServer("foreign",1,"eco-modern")=="FORBIDDEN")
swap(plot.f1,"eco-modern")
assert(plot.f2:GetAttribute("Finish")=="glass")
swap(plot.f2,"industrial")
swap(plot.f2,"glass")
swap(plot.f2,"industrial")
swap(plot.f1,"industrial")
swap(plot.f1,"eco-modern")
swap(plot.f1,"glass")
swap(plot.f1,"eco-modern")
swap(plot.f2,"eco-modern")
local delta = plot.f2.EcoTerrace.Ledge.Position-plot.f1.EcoTerrace.Ledge.Position
assert((delta-Vector3.new(0,10,0)).Magnitude<.001)
return "PASS all six transitions, two aligned ledges, unchanged readings"
