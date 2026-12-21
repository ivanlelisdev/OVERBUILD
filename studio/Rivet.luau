-- Rivet R1. Presentation only. Consumers supply copy, solver readings and commands.
local Rivet = {}
local rgb = Color3.fromRGB
local P = table.freeze({
    Ink=rgb(21,21,35), Panel=rgb(38,38,60), White=rgb(255,255,255),
    Build=rgb(255,220,64), Income=rgb(138,250,88), Plan=rgb(73,202,255),
    Milestone=rgb(193,142,255), Caution=rgb(255,159,38), Danger=rgb(255,72,67),
    Disabled=rgb(95,102,127), Pending=rgb(59,77,119),
})
Rivet.colors = P
local px = UDim2.fromOffset
local function box(parent,name,size,position,color,radius)
    local v = Instance.new("Frame")
    v.Name, v.Size, v.Position = name,size,position
    v.BorderSizePixel = 0
    v.BackgroundColor3 = color or P.Ink
    v.BackgroundTransparency = color and 0 or 1
    if radius then
        Instance.new("UICorner",v).CornerRadius = UDim.new(0,radius)
    end
    v.Parent = parent
    return v
end
local function stroke(parent,width,color)
    local edge = Instance.new("UIStroke")
    edge.Color, edge.Thickness = color or P.Ink,width
    edge.Parent = parent
    return edge
end
function Rivet.label(parent,name,text,size,bounds,position,outlined)
    local t = Instance.new("TextLabel")
    t.Name,t.Text,t.BackgroundTransparency = name,text,1
    t.Font,t.TextColor3,t.TextSize = Enum.Font.FredokaOne,P.White,size
    t.Size,t.Position = bounds,position
    if outlined ~= false then stroke(t,math.clamp(size*.115,1.5,3.5)) end
    t.Parent = parent
    return t
end

-- Decode the approved local R1 artwork on first use. Retain a native fallback
-- for restricted environments and clients with no editable image budget.
local art = require(script.Parent:WaitForChild("RivetArt"))
local cache = {}
local function imageFor(key)
    if cache[key] == nil then
        local ok, result = pcall(function()
            local spec = art[key]
            local size = spec and Vector2.new(spec[1],spec[2]) or Vector2.new(24,24)
            local image = game:GetService("AssetService"):CreateEditableImage({Size=size})
            if not image then return false end
            local pixels
            if spec then
                local codec = game:GetService("EncodingService")
                local bytes = codec:Base64Decode(buffer.fromstring(spec[3]))
                pixels = codec:DecompressBuffer(bytes,Enum.CompressionAlgorithm.Zstd)
            else
                pixels = buffer.create(24*24*4)
                for y=0,23 do
                    for x=0,23 do
                        local lit = (math.floor(x/12)+math.floor(y/12))%2==0
                        if key=="Stripe" then lit = (x+math.floor(y/2))%24<11 end
                        if lit then buffer.writeu32(pixels,4*(y*24+x),0xffffffff) end
                    end
                end
            end
            image:WritePixelsBuffer(Vector2.zero,size,pixels)
            return Content.fromObject(image)
        end)
        cache[key] = ok and result or false
    end
    return cache[key]
end

local function texture(parent,key,alpha)
    local content = imageFor(key)
    if not content then return end
    local tile = Instance.new("ImageLabel")
    tile.Name,tile.BackgroundTransparency = key,1
    tile.Size = UDim2.fromScale(1,1)
    tile.ImageContent,tile.ImageTransparency = content,alpha
    tile.ScaleType,tile.TileSize = Enum.ScaleType.Tile,px(24,24)
    local corner = parent:FindFirstChildOfClass("UICorner")
    if corner then corner:Clone().Parent = tile end
    tile.Parent = parent
end

function Rivet.icon(parent,key,position,size)
    if art[key] then
        local content = imageFor(key)
        if content then
            local icon = Instance.new("ImageLabel")
            icon.Name,icon.BackgroundTransparency = "Icon",1
            icon.ImageContent,icon.ScaleType = content,Enum.ScaleType.Fit
            icon.Size,icon.Position = px(size,size),position
            icon.Parent = parent
            return icon
        end
        if key=="Exit" then
            return Rivet.label(parent,"Icon","→",size,px(size,size),position)
        elseif key=="Structural" then key="Beam"
        elseif key=="Landmark" then key="Plan"
        elseif key=="Generator" then key="Tool"
        elseif key=="Homes" or key=="Retail" then key="Office" end
    end
    local canvas = box(parent,"Icon",px(40,40),position)
    Instance.new("UIScale",canvas).Scale = size/40
    local function shape(x,y,w,h,color,angle,radius,line)
        local v=box(canvas,"Detail",px(w,h),px(x,y),color,radius)
        v.Rotation=angle or 0
        if line then stroke(v,line) end
        return v
    end
    local white,ink,gold=P.White,P.Ink,P.Build
    if key=="Helmet" then
        shape(4,6,32,29,gold,0,14,2)
        shape(15,3,10,19,rgb(255,233,113),0,4,2)
        shape(2,24,36,10,P.Caution,0,5,2)
        shape(6,26,21,2,white)
    elseif key=="Cash" then
        canvas.Rotation=-12
        shape(2,12,36,21,rgb(27,153,77),0,3,2)
        shape(2,7,36,20,P.Income,0,3,2)
        shape(12,10,14,14,rgb(38,169,86),0,8,1)
        shape(23,7,7,26,gold,0,1,2)
    elseif key=="Plan" then
        canvas.Rotation=10
        shape(5,5,30,30,rgb(27,110,214),0,2,2)
        shape(11,11,18,18,P.Plan,0,0,1)
        shape(18,11,2,12,white)
        shape(19,21,10,2,white)
        for _,x in {2,31} do shape(x,2,7,36,white,0,4,2) end
    elseif key=="Tool" then
        canvas.Rotation=42
        shape(15,12,10,27,P.Caution,0,5,2)
        shape(10,1,20,17,rgb(194,219,251),0,7,2)
        shape(16,0,8,10,ink,0,3)
        shape(18,31,4,4,ink,0,2)
    elseif key=="Crane" then
        shape(7,4,10,32,gold,0,1,2)
        for i=0,2 do shape(6,14+i*7,12,2,ink,i%2==0 and 35 or -35) end
        shape(2,6,36,7,gold,0,2,2)
        shape(30,13,3,12,ink)
        shape(26,23,11,6,P.Caution,0,2,2)
        shape(3,34,18,4,ink)
    elseif key=="Beam" then
        canvas.Rotation=-18
        shape(6,8,29,24,rgb(72,111,167),0,2,2)
        for _,y in {5,28} do shape(3,y,35,7,rgb(179,228,255),0,2,2) end
        shape(10,12,5,16,white,0,0,2)
    elseif key=="Office" then
        shape(3,6,34,30,white,0,3,2)
        for i=0,2 do shape(6+10*i,11,8,19,P.Plan,0,1,1) end
        shape(3,19,34,3,ink)
    elseif key=="Warning" then
        local t=Rivet.label(canvas,"Triangle","▲",39,px(40,40),px(0,0),true)
        t.Font,t.TextColor3=Enum.Font.GothamBold,gold
        Rivet.label(canvas,"Mark","!",21,px(40,30),px(0,9)).TextColor3=ink
    else
        canvas:Destroy()
        error("Unknown Rivet icon: "..tostring(key))
    end
    return canvas
end

local function finish(face)
    local shade=Instance.new("UIGradient")
    shade.Rotation=90
    shade.Color=ColorSequence.new({
        ColorSequenceKeypoint.new(0,P.White),ColorSequenceKeypoint.new(.84,rgb(235,235,245)),
        ColorSequenceKeypoint.new(.85,rgb(198,198,218)),ColorSequenceKeypoint.new(1,rgb(190,190,210)),
    })
    shade.Parent=face
    texture(face,"Checker",.90)
    box(face,"Glint",UDim2.new(1,-16,0,4),px(8,1),P.White,3).BackgroundTransparency=.55
end

function Rivet.header(parent,name,pos,size,caption,key,color)
    local face=box(parent,name,size,pos,color,12)
    finish(face)
    Rivet.icon(face,key,px(10,5),size.Y.Offset-10)
    local title=Rivet.label(face,"Title",caption,30,UDim2.new(1,-size.Y.Offset-18,1,-4),px(size.Y.Offset+6,0))
    title.TextXAlignment=Enum.TextXAlignment.Left
    return face
end

function Rivet.panel(parent,name,pos,size)
    local shell=box(parent,name,size,pos,P.Ink,18)
    local plate=box(shell,"Plate",UDim2.new(1,-8,1,-12),px(4,4),rgb(52,52,78),14)
    local shade=Instance.new("UIGradient")
    shade.Rotation=90
    shade.Color=ColorSequence.new(P.White,rgb(146,146,170))
    shade.Parent=plate
    texture(plate,"Checker",.954)
    box(plate,"Glint",UDim2.new(1,-20,0,2),px(10,1),P.White,2).BackgroundTransparency=.8
    return plate
end

-- button and card return a native selectable target. State belongs to that target.
local function target(parent,name,position,size,color,callback)
    local hit=Instance.new("TextButton")
    hit.Name,hit.Size,hit.Position=name,size,position
    hit.Text,hit.BackgroundTransparency,hit.AutoButtonColor="",1,false
    local minimum=Instance.new("UISizeConstraint",hit)
    minimum.MinSize=Vector2.new(44,44)
    local base=box(hit,"Base",UDim2.fromScale(1,1),px(0,0),P.Ink,13)
    local face=box(base,"Face",UDim2.new(1,-8,1,-12),px(4,3),color,10)
    finish(face)
    local ring=stroke(base,3,P.White)
    local function refresh()
        local state=hit:GetAttribute("State")
        local pending,disabled=state=="Pending",state=="Disabled"
        local down=hit.GuiState==Enum.GuiState.Press or state=="Pressed"
        local focused=game:GetService("GuiService").SelectedObject==hit or state=="Focused"
        ring.Enabled=focused and not disabled and not pending
        face.Position=px(4,down and 6 or 3)
        if not hit:GetAttribute("Catalogue") then
            face.BackgroundColor3=pending and P.Pending or disabled and P.Disabled or color
        end
        if face:FindFirstChild("Caption") then
            face.Caption.Text=pending and "Wait…" or hit:GetAttribute("Caption")
        end
        if face:FindFirstChild("Detail") then
            face.Detail.Text=pending and "Please wait" or disabled and (hit:GetAttribute("DisabledText") or "Unavailable") or hit:GetAttribute("Detail")
        end
    end
    hit:SetAttribute("State","Default")
    hit:GetAttributeChangedSignal("State"):Connect(refresh)
    hit:GetPropertyChangedSignal("GuiState"):Connect(refresh)
    hit.SelectionGained:Connect(refresh)
    hit.SelectionLost:Connect(refresh)
    hit.Activated:Connect(function()
        if hit.Interactable and callback then callback(hit) end
    end)
    hit.Parent=parent
    refresh()
    return hit,face
end
function Rivet.state(hit,state)
    assert(state=="Default" or state=="Pressed" or state=="Focused" or state=="Disabled" or state=="Pending")
    local enabled=state~="Disabled" and state~="Pending"
    hit.Interactable,hit.Selectable=enabled,enabled
    hit:SetAttribute("State",state)
end
function Rivet.button(parent,name,pos,size,caption,key,color,callback)
    local hit,face=target(parent,name,pos,size,color,callback)
    hit:SetAttribute("Caption",caption)
    local large=size.X.Offset>=170 and size.Y.Offset>=62
    local width=large and 44 or 32
    if key then Rivet.icon(face,key,UDim2.new(0,8,.5,-width/2),width) end
    local start=key and (width+12) or 6
    Rivet.label(face,"Caption",caption,large and 25 or 19,UDim2.new(1,-start-5,1,0),px(start,0),true)
    return hit
end
function Rivet.card(parent,name,pos,size,caption,detail,key,color,callback)
    local hit,face=target(parent,name,pos,size,color,callback)
    hit:SetAttribute("Caption",caption)
    hit:SetAttribute("Detail",detail)
    if size.Y.Offset>=132 then
        if face:FindFirstChild("Checker") then face.Checker.ImageTransparency=.975 end
        face.Glint.Visible=false
        local artHeight=size.Y.Offset-74
        local artPanel=box(face,"Art",UDim2.new(1,-10,0,artHeight),px(5,5),color,9)
        texture(artPanel,"Stripe",.88)
        local w=math.min(size.X.Offset-24,math.floor(artHeight*1.32))
        Rivet.icon(artPanel,key,UDim2.new(.5,-w/2,.5,-w/2),w)
        Rivet.label(face,"Caption",caption,20,UDim2.new(1,-12,0,25),px(6,artHeight+6))
        Rivet.label(face,"Detail",detail,16,UDim2.new(1,-12,0,21),px(6,artHeight+31)).TextColor3=rgb(172,234,255)
        local function selection()
            hit.Base.BackgroundColor3=hit:GetAttribute("Selected") and P.Build or P.Ink
            face.BackgroundColor3=hit:GetAttribute("Selected") and rgb(56,51,74) or rgb(23,24,44)
            if not hit.Interactable then face.BackgroundColor3=P.Panel end
        end
        hit:GetAttributeChangedSignal("Selected"):Connect(selection)
        hit:GetAttributeChangedSignal("State"):Connect(selection)
        hit:SetAttribute("Catalogue",true)
        selection()
        return hit
    end
    Rivet.icon(face,key,UDim2.new(0,8,.5,-18),36)
    box(face,"Backing",UDim2.new(1,-54,1,-10),px(50,5),P.Panel,7)
    Rivet.label(face,"Caption",caption,17,UDim2.new(1,-56,.5,-5),px(51,5))
    Rivet.label(face,"Detail",detail,14,UDim2.new(1,-56,.5,-5),UDim2.new(0,51,.5,-2)).TextColor3=P.Income
    return hit
end

function Rivet.progress(parent,pos,width)
    local track=box(parent,"Progress",UDim2.new(width.Scale,width.Offset,0,16),pos,P.Ink,8)
    box(track,"Fill",UDim2.new(),px(3,3),P.Milestone,6)
    texture(track.Fill,"Stripe",.83)
    box(track.Fill,"Highlight",UDim2.new(1,0,0,3),px(0,0),P.White,3).BackgroundTransparency=.6
    return track
end
function Rivet.fill(track,fraction,color)
    local n=math.clamp(fraction,0,1)
    track.Fill.Visible=n>0
    track.Fill.Size=UDim2.new(n,-6*n,1,-6)
    track.Fill.BackgroundColor3=color
    track:SetAttribute("Fraction",fraction)
end
function Rivet.warning(parent,pos,width)
    local panel=box(parent,"Warning",UDim2.new(width.Scale,width.Offset,0,100),pos,P.Panel,12)
    stroke(panel,3)
    texture(panel,"Checker",.95)
    Rivet.icon(panel,"Warning",px(7,6),40)
    local label=Rivet.label(panel,"Condition","",18,UDim2.new(1,-64,0,23),px(53,5))
    label.TextXAlignment=Enum.TextXAlignment.Left
    local detail=Rivet.label(panel,"Location","",16,label.Size,px(53,27))
    detail.TextXAlignment=Enum.TextXAlignment.Left
    Rivet.progress(panel,px(10,53),UDim.new(1,-20))
    Rivet.label(panel,"Advice","",15,UDim2.new(1,-16,0,25),px(8,70))
    return panel
end
-- The server supplies the classification. Never infer safety from a clipped gauge.
function Rivet.reading(panel,condition,location,ratio,advice,color)
    panel.Condition.Text=string.format("%s  ·  %.1f%%",condition,100*ratio)
    panel.Location.Text=location
    panel.Advice.Text=advice
    panel.Condition.TextColor3=color:Lerp(P.White,.48)
    Rivet.fill(panel.Progress,ratio,color)
end
return table.freeze(Rivet)
