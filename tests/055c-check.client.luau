-- Run after the gallery in a disposable Play session.
local g=game.Players.LocalPlayer.PlayerGui.RivetStudy
local p=g.Sheet
local service=game:GetService("GuiService")
local function settle()
    task.wait(.12)
end
local failures={}
local function check(ok,msg)
    if not ok then table.insert(failures,msg) end
end
for _,mode in {"Default","Income","States","Default"} do
    g:SetAttribute("Mode",mode)
    settle()
    for _,v in p:GetDescendants() do
        if v:IsA("TextLabel") then check(v.TextFits,mode..v.Text) end
        if v:IsA("GuiButton") then
            check(math.min(v.AbsoluteSize.X,v.AbsoluteSize.Y)>=44,v.Name)
        end
    end
    if mode=="States" then
        check(p.Office.Base.UIStroke.Enabled,"focus")
        check(p.Brace.Base.Face.Position.Y.Offset==6,"press")
        for _,v in {p.Plans,p.Repair} do
            check(not v.Interactable and not v.Selectable,v.Name)
        end
    end
end
local origin=p.AbsolutePosition-g.AbsolutePosition
local margin=g.AbsoluteSize-p.AbsoluteSize-origin
check(math.min(origin.X,origin.Y,margin.X,margin.Y)>=0,"bounds")
service.SelectedObject=p.Office
settle()
check(p.Office.Base.UIStroke.Enabled,"selection")
service.SelectedObject=nil
assert(#failures==0,table.concat(failures,", "))
return "PASS "..tostring(g.AbsoluteSize)
