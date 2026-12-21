-- Client, disposable Play only. The sample data never calls a gameplay remote.
local ui=require(game.ReplicatedStorage.Rivet)
local p=game.Players.LocalPlayer
local gui=p.PlayerGui
local px=UDim2.fromOffset
local C=ui.colors
assert(not gui:FindFirstChild("RivetStudy"))
local study=Instance.new("ScreenGui")
study.Name="RivetStudy"
study.ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets
study.DisplayOrder=50
study.ResetOnSpawn=false
study.Parent=gui
local panel=Instance.new("Frame")
panel.Name="Sheet"
panel.BackgroundColor3=C.Ink
panel.BorderSizePixel=0
panel.Size=px(312,302)
panel.AnchorPoint=Vector2.new(.5,.5)
panel.Position=UDim2.fromScale(.5,.5)
Instance.new("UICorner",panel).CornerRadius=UDim.new(0,16)
panel.Parent=study
local header=ui.label(panel,"Title","Floor plans",22,px(176,38),px(39,0))
header.TextXAlignment=Enum.TextXAlignment.Left
ui.icon(panel,"Helmet",px(9,6),25)
ui.label(panel,"Milestone","3 / 5 floors",15,px(97,38),px(209,0)).TextColor3=C.Build
local meter=ui.progress(panel,px(10,33),UDim.new(1,-20))
ui.fill(meter,.6,C.Milestone)
local function action(hit)
    study:SetAttribute("Count",(study:GetAttribute("Count") or 0)+1)
    study:SetAttribute("Last",hit.Name)
    ui.state(hit,"Pending")
    task.delay(.8,function() if hit.Parent then ui.state(hit,"Default") end end)
end
local a=ui.card(panel,"Office",px(8,52),px(144,65),"Office","+12 / 10s","Office",C.Plan,action)
local b=ui.card(panel,"Plans",px(160,52),px(144,65),"Plans","3 saved","Plan",C.Milestone,action)
local warning=ui.warning(panel,px(10,121),UDim.new(1,-20))
ui.reading(warning,"Overload","Floor 1 · East posts",1.222826,"Brace for 20s to reach 94.1%",C.Danger)
local left=ui.button(panel,"Brace",px(8,231),px(144,61),"Brace","Beam",C.Build,action)
local right=ui.button(panel,"Repair",px(160,231),px(144,61),"Repair","Tool",C.Plan,action)
a.NextSelectionRight,b.NextSelectionLeft=b,a
left.NextSelectionRight,right.NextSelectionLeft=right,left
a.NextSelectionDown,b.NextSelectionDown=left,right
left.NextSelectionUp,right.NextSelectionUp=a,b
local cash=ui.icon(header,"Cash",px(138,5),26)
local crane=ui.icon(header,"Crane",px(108,5),26)
local function display()
    local state=study:GetAttribute("Mode") or "Default"
    for _,hit in {a,b,left,right} do ui.state(hit,"Default") end
    cash.Visible,crane.Visible=state=="Income",state=="Income"
    if state=="States" then
        ui.state(a,"Focused")
        ui.state(b,"Disabled")
        ui.state(left,"Pressed")
        ui.state(right,"Pending")
    elseif state=="Income" then
        ui.reading(warning,"Caution","Floor 1 · East posts",.940635,"15s left · After expiry 122.3%",C.Caution)


    else
        ui.reading(warning,"Overload","Floor 1 · East posts",1.222826,"Brace for 20s to reach 94.1%",C.Danger)
    end
end
study:GetAttributeChangedSignal("Mode"):Connect(display)
display()
return study:GetFullName()
