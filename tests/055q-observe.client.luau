-- Fresh solo Studio Client. Read PlayerGui attributes QMetrics and QLedger.
assert(game:GetService("RunService"):IsStudio())
local p=game.Players.LocalPlayer
local gui=p.PlayerGui
assert(not gui:GetAttribute("QLedger"))
local start=p:GetAttribute("Cash")
local paid,count,grants=0,0,0
local seen={}
local function record()
    gui:SetAttribute("QLedger",game.HttpService:JSONEncode({
        start=start,cash=p:GetAttribute("Cash"),rent=paid,batches=count,grants=grants
    }))
end
p:GetAttributeChangedSignal("Cash"):Connect(record)
p:GetAttributeChangedSignal("GraduateReceipt"):Connect(function()
    grants+=1
    record()
end)
p:GetAttributeChangedSignal("RentReceipt"):Connect(function()
    local r=game.HttpService:JSONDecode(p:GetAttribute("RentReceipt"))
    assert(not seen[r.id])
    seen[r.id]=true
    count+=1
    paid+=r.amount
    record()
end)
record()
task.spawn(function()
    local stats=game:GetService("Stats")
    local frames,mem,rx,tx={},{},{},{}
    local function summary(t)
        table.sort(t)
        return {t[math.ceil(#t*.5)],t[math.ceil(#t*.95)],t[#t]}
    end
    task.wait(10)
    local startTime=time()
    local nextSample=startTime
    repeat
        local dt=game:GetService("RunService").RenderStepped:Wait()
        table.insert(frames,dt*1000)
        if time()>=nextSample then
            nextSample=time()+1
            table.insert(mem,stats:GetTotalMemoryUsageMb())
            table.insert(rx,stats.DataReceiveKbps)
            table.insert(tx,stats.DataSendKbps)
        end
    until time()-startTime>=30
    gui:SetAttribute("QMetrics",game.HttpService:JSONEncode({
        n=#frames,polls=#mem,ms=summary(frames),mb=summary(mem),rx=summary(rx),tx=summary(tx)
    }))
end)
return {version(),tostring(workspace.CurrentCamera.ViewportSize),tostring(UserSettings().GameSettings.SavedQualityLevel)}
