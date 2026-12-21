-- Disposable Client review of 055c1 only. All values are illustrative.
local gui=game.Players.LocalPlayer.PlayerGui
local ui=require(game.ReplicatedStorage.Rivet)
local C,px=ui.colors,UDim2.fromOffset
local s=Instance.new("ScreenGui")
s.Name="Review"
s.ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets
s.Parent=gui
local function label(p,t,x,y,w,h,size,color)
    local l=ui.label(p,"Copy",t,size,px(w,h),px(x,y))
    l.TextColor3=color or C.White
    return l
end
local function button(p,t,x,y,w,h,key,color)
    return ui.button(p,t,px(x,y),px(w,h),t,key,color)
end
local function draw()
    s:ClearAllChildren()
    local mode=s:GetAttribute("View")
    local W,H=s.AbsoluteSize.X,s.AbsoluteSize.Y
    local small=W<1000
    local pad=small and 10 or 22
    local function panel(x,y,w,h)
        return ui.panel(s,"Sample",px(x,y),px(w,h))
    end
    label(s,"STUDIO SAMPLE",W/2-90,H-19,180,18,14)
    if mode=="Menu" then
        local w,h=small and 846 or 770,small and 446 or 548
        local scale=math.min(1,(H-26)/h)
        local p=panel((W-w*scale)/2,(H-h*scale)/2-6,w,h)
        Instance.new("UIScale",p.Parent).Scale=scale
        local head=ui.header(p,"Header",px(0,0),px(w-8,58),"Floor plans","Plan",C.Plan)
        button(head,"×",w-79,0,66,66,nil,C.Danger)
        label(p,"Choose floor 4",12,60,150,30,19)
        label(p,"$360 available",w-190,60,165,30,19,C.Build)
        local data={
            {"Office","+12 / 10s",0x39c6ff},{"Homes","Residents",0xfd92d2},{"Retail","Shop rent",0xa4ed49},
            {"Generator","+1 power",0xffa83d},{"Structural","Support",0x949fff},{"Landmark","25 floors",0xca79ff}
        }
        local cw,ch=(w-60)/3,(h-176)/2
        for i,row in data do
            local n=row[1]
            local card=ui.card(p,n,px(14+(i-1)%3*(cw+9),94+math.floor((i-1)/3)*(ch+7)),px(cw,ch),n,row[2],n,Color3.fromHex(string.format("%06x",row[3])))
            if i==1 then card:SetAttribute("Selected",true) end
            if i==6 then card:SetAttribute("DisabledText",row[2]) ui.state(card,"Disabled") end
        end
        label(p,"Earn rent while connected.",14,h-76,238,25,18)
        label(p,"Office · +10 WU",14,h-52,154,22,17,C.Income)
        button(p,"Preview · $120",w-202,h-77,174,66,nil,C.Build)
        return
    end
    button(s,"Evacuate",pad,pad,149,55,"Exit",C.Danger)
    if mode=="Risk" or mode=="Brace" then
        local risk=mode=="Risk"
        local color=risk and C.Danger or C.Caution
        local head=ui.header(s,"Alert",px(W/2-180,pad),px(360,78),risk and "Overload" or "Caution","Warning",color)
        head.Title.Size=px(240,42)
        label(head,"FLOOR 1 · EAST POSTS",72,39,260,28,18)
        ui.icon(s,"Warning",px(W*.58,H*.58),52)
        local p=panel(W-352,H-276,330,242)
        ui.reading(ui.warning(p,px(10,15),UDim.new(0,302)),risk and "Overload" or "Caution","Floor 1 · East posts",risk and 1.223 or .941,
            risk and "Over the 100% limit" or "15s left · After expiry 122.3%",color)
        label(p,risk and "Brace for 20s to reach 94.1%" or "Temporary support",10,118,302,34,18)
        button(p,risk and "Brace · Free" or "Review options",10,160,302,60,"Beam",C.Build)
        return
    end
    local gw=small and 245 or 320
    local goal=panel(W-pad-gw,pad,gw,small and 82 or 106)
    ui.icon(goal,"Helmet",px(9,14),small and 42 or 57)
    local left=small and 54 or 70
    label(goal,"3 / 5 · BUILDER BADGE",left,4,gw-left-20,22,small and 14 or 17,C.Build)
    label(goal,"Reach floor 5",left,25,gw-left-20,26,small and 17 or 22)
    ui.fill(ui.progress(goal,px(left,small and 51 or 62),UDim.new(0,gw-left-22)),.6,C.Milestone)
    local x=small and 129 or pad
    ui.icon(s,"Cash",px(x,H-93),small and 52 or 65)
    label(s,"$360",x+(small and 49 or 65),H-100,125,47,39)
    label(s,"+$36 / 10s",x+(small and 49 or 65),H-55,125,31,21,C.Income)
    if mode=="Rent" then
        local p=panel(W-355,148,330,365)
        local head=ui.header(p,"Rent",px(0,0),px(322,60),"Rent","Cash",C.Income)
        button(head,"×",265,4,48,49,nil,C.Danger)
        for i=1,3 do
            local y=76+(i-1)*74
            ui.panel(p,"Row",px(5,y-3),px(310,71))
            ui.icon(p,"Office",px(12,y),58)
            label(p,"F"..(4-i).." · Office",72,y,126,26,19)
            label(p,"Operating",72,y+26,126,23,16,C.Income)
            label(p,"+$12",218,y,85,50,20,C.Income)
        end
        label(p,"Every 10s",12,300,120,36,20)
        label(p,"+$36",215,300,88,36,23,C.Build)
        return
    end
    for i,row in {{"Floors","Plan",C.Plan},{"Rent","Cash",C.Income},{"Inspect","Tool",C.Milestone}} do
        button(s,row[1],pad,small and 78+(i-1)*58 or 174+(i-1)*91,small and 138 or 176,small and 52 or 76,row[2],row[3])
    end
    label(s,"+12",W*.57,H*.39,110,30,26,C.Income)
    label(s,"F3 RENT",W*.57,H*.39+28,110,24,17)
    button(s,"Build F4  $120",W/2-117,H-95,234,72,"Crane",C.Build)
    local w=small and 178 or 235
    local p=panel(W-pad-w,small and 108 or H-147,w,116)
    label(p,"Stable     23.4%",5,6,w-18,30,18,C.Income)
    ui.fill(ui.progress(p,px(12,40),UDim.new(0,w-32)),.234,C.Income)
    label(p,"Load limit    100%",5,60,w-18,28,17)
end
s:GetAttributeChangedSignal("View"):Connect(draw)
s:SetAttribute("View","HUD")
