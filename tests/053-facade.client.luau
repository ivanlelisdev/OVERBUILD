-- Client after 022 and a single office. Run again after three rent payments.
local r = game.ReplicatedStorage
local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local f = plot.f1
local remote = r.SetFacade
if remote:GetAttribute("Result") then return remote:GetAttribute("Result") end
assert(f:GetAttribute("Use")=="office" and f:GetAttribute("Finish")=="glass")
local original = {}
for _,part in f:GetDescendants() do
    if part:IsA("BasePart") then
        original[part] = {part.CFrame,part.Size,part.Mass,part.Color,part.Material,part.Transparency,part.Reflectance}
    end
end
local revision = plot:GetAttribute("SupportRevision")
local readings = f:GetAttributes()
local function check(style)
    assert(f:GetAttribute("Finish")==style and plot:GetAttribute("SupportRevision")==revision)
    for key,value in readings do
        if key~="Finish" then assert(f:GetAttribute(key)==value,key) end
    end
    local plates = 0
    for part,v in original do
        assert(part:IsDescendantOf(f) and part.CFrame==v[1] and part.Size==v[2] and math.abs(part.Mass-v[3])<.001,part.Name)
        if part.Name:match("^Pane") and part.Material==Enum.Material.DiamondPlate then plates+=1 end
        if style=="glass" then
            assert(part.Color==v[4] and part.Material==v[5] and part.Transparency==v[6] and part.Reflectance==v[7],part.Name)
        end
    end
    assert(plates==(style=="glass" and 0 or 8),plates)
end
assert(remote:InvokeServer("foreign",1,"industrial")=="FORBIDDEN")
assert(remote:InvokeServer(id,1,"steel")=="INVALID")
assert(remote:InvokeServer(id,1,"industrial",0)=="INVALID")
assert(remote:InvokeServer(id,2,"industrial")=="UNAVAILABLE")
check("glass")
local function mark(msg) remote:SetAttribute("Result",msg) end
mark("armed")
task.spawn(function()
    local cash=p:GetAttribute("Cash")
    for _,style in {"glass","industrial","glass"} do
        if f:GetAttribute("Finish")~=style then
            assert(remote:InvokeServer(id,1,style)=="UPDATED")
            assert(remote:InvokeServer(id,1,style)=="UNCHANGED")
            task.wait(.4)
        end
        check(style)
        mark(style.." "..cash)
        local limit=time()+12
        repeat task.wait(.05) until p:GetAttribute("Cash")~=cash or time()>limit
        cash+=12
        assert(p:GetAttribute("Cash")==cash)
        check(style)
    end
    mark("PASS 3 x 12 cash, unchanged floor and geometry")
end)
return "armed"
