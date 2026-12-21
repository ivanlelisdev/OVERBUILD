-- Studio client study only. No gameplay actions or remote calls.
local gui=game.Players.LocalPlayer.PlayerGui
local ui=require(game.ReplicatedStorage.Rivet)
local px=UDim2.fromOffset
local C=ui.colors
local s=Instance.new("ScreenGui")
s.Name="RivetComponents"
s.ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets
s.Parent=gui
local sheet=ui.panel(s,"Samples",UDim2.fromScale(.5,.5),px(876,478))
sheet.Parent.AnchorPoint=Vector2.new(.5,.5)
local function click(hit)
    s:SetAttribute("Last",hit.Name)
    s:SetAttribute("Count",(s:GetAttribute("Count") or 0)+1)
end
local header=ui.header(sheet,"Header",px(2,1),px(864,52),"Floor plans","Plan",C.Plan)
ui.label(header,"Study","STUDIO  /  COMPONENTS",16,px(245,45),px(618,6)).TextColor3=C.White
local data={
    {"Office","+12 / 10s",0x39c6ff},{"Homes","Residents",0xfd92d2},{"Retail","Shop rent",0xa4ed49},
    {"Generator","+1 power",0xffa83d},{"Structural","Support",0x949fff},{"Landmark","25 floors",0xca79ff}
}
for i,item in data do
    local n=item[1]
    local card=ui.card(sheet,n,px(14+(i-1)%3*181,58+math.floor((i-1)/3)*162),px(174,156),n,item[2],n,
        Color3.fromHex(string.format("%06x",item[3])),click)
    if i==1 then card:SetAttribute("Selected",true) end
    if i==6 then card:SetAttribute("DisabledText",item[2]) ui.state(card,"Disabled") end
end
for i,row in {{"Floors","Plan",C.Plan},{"Rent","Cash",C.Income},{"Inspect","Tool",C.Milestone}} do
    ui.button(sheet,row[1],px(14+(i-1)*181,386),px(174,68),row[1],row[2],row[3],click)
end
ui.button(sheet,"Exit",px(574,60),px(154,56),"Evacuate","Exit",C.Danger,click)
ui.icon(sheet,"Helmet",px(579,136),50)
ui.label(sheet,"Goal","Reach floor 5",23,px(202,32),px(638,129))
ui.fill(ui.progress(sheet,px(641,169),UDim.new(0,195)),.6,C.Milestone)
ui.reading(ui.warning(sheet,px(570,208),UDim.new(0,282)),"Overload","Floor 1 · East posts",1.223,"Brace for 20s to reach 94.1%",C.Danger)
ui.button(sheet,"Brace",px(570,318),px(282,56),"Brace · Free","Beam",C.Build,click)
ui.button(sheet,"Build",px(570,386),px(282,68),"Build F4  $120","Crane",C.Build,click)
task.wait(.25)
for _,v in s:GetDescendants() do
    if v:IsA("TextLabel") then assert(v.TextFits,v.Text) end
end
return "PASS"
