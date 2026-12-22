-- Studio Client after 055n-ahead, before talking to Hank. Read PlayerGui.Isolation after 45s.
local p=game.Players.LocalPlayer
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local api=game.ReplicatedStorage.HankPractice
local gui=p.PlayerGui
local function run()
    local cash=p:GetAttribute("Cash")
    local rent=0
    local conn=p:GetAttributeChangedSignal("RentReceipt"):Connect(function()
        rent+=game.HttpService:JSONDecode(p:GetAttribute("RentReceipt")).amount
    end)
    local snapshots={}
    for _,obj in {p,plot,plot.Foundation,plot.f1,plot.f2,plot.f3} do
        snapshots[obj]=obj:GetAttributes()
    end
    local d=api:InvokeServer("Start")
    local id=d.id
    local function act(stage,retry)
        assert(d.stage==stage,stage.." got "..d.stage)
        local old=d
        d=assert(api:InvokeServer(stage,old.id,old.step),stage)
        if retry then
            local again=api:InvokeServer(stage,old.id,old.step)
            assert(again.step==d.step and again.budget==d.budget and again.stage==d.stage)
        end
    end
    assert(not api:InvokeServer("Claim",id,d.step))
    assert(not api:InvokeServer("Find",id,99))
    act("Find")
    act("Brace")
    assert(d.ratio<1 and d.after>1)
    act("Compare")
    assert(d.wrong==1.25 and d.budget==100)
    act("Reject")
    assert(d.repair==.9375)
    act("Repair",true)
    assert(d.budget==70 and d.health==1)
    for _=1,46 do
        task.wait(.5)
        d=api:InvokeServer("Read",id)
        if d.stage=="Expiry" then break end
    end
    assert(d.stage=="Expiry" and not d.expires)
    for _=1,20 do
        task.wait(1)
        d=api:InvokeServer("Read",id)
        assert(d.ratio==.9375 and d.health==1 and d.class=="Caution",d.class)
    end
    act("Expiry")
    act("Stable")
    assert(d.id~=id and d.crew==3 and not api:InvokeServer("Read",id))
    assert(not api:InvokeServer("Cut",d.id,d.step))
    act("Evacuate")
    assert(d.crew==0)
    act("Cut",true)
    assert(d.first=="f3/sw" and d.running==2 and d.salvage==60)
    act("Report")
    act("Claim",true)
    assert(d.budget==120 and d.salvage==0)
    act("Quote")
    act("Restore",true)
    assert(d.budget==0 and d.running==3 and d.restored=="f3")
    act("Survivors")
    assert(api:InvokeServer("Leave",d.id) and not api:InvokeServer("Read",d.id))
    task.wait(.75)
    conn:Disconnect()
    for obj,attrs in snapshots do
        assert(obj.Parent)
        for k,v in attrs do
            if k~="Cash" and k~="RentReceipt" then assert(obj:GetAttribute(k)==v,k) end
        end
    end
    assert(not plot:FindFirstChild("f4") and rent>0 and p:GetAttribute("Cash")==cash+rent)
    return "PASS rent +"..rent
end
gui:SetAttribute("Isolation","Running")
task.spawn(function()
    local ok,result=pcall(run)
    gui:SetAttribute("Isolation",ok and result or tostring(result))
end)
