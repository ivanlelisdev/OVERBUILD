-- Inject into ServerScriptService in disposable Edit. Start two StudioTestService clients.
local service=game:GetService("StudioTestService")
local plot=workspace.Plots["plot-1"]
local report=Instance.new("RemoteEvent")
report.Name="Check043"
local seen={}
local count,ready=0,0
report.OnServerEvent:Connect(function(player,raw,point)
    if raw=="ready" then ready+=1 return end
    if seen[player] or raw~=plot:GetAttribute("BreakSnapshot") then return end
    local event=game.ServerStorage.DropHistory:Invoke(plot)[1]
    if not event or event.pivot~=point then return end
    seen[player]=true
    count+=1
end)
report.Parent=game.ReplicatedStorage
local function run()
    local deadline=time()+85
    repeat task.wait(.1) until ready==2 and plot:GetAttribute("FloorCount")==3 or time()>deadline
    assert(plot:GetAttribute("FloorCount")==3,"build timeout")
    task.wait(1)
    for _,post in plot.f2:GetDescendants() do
        if post.Name=="Post" then post:SetAttribute("Health",0) end
    end
    repeat task.wait(.1) until count==2 or time()>deadline
    assert(count==2,"reports "..count)
    local event=game.ServerStorage.DropHistory:Invoke(plot)[1]
    assert(#event.failed==4 and #event.survivors==1 and event.survivors[1]=="f1")
    return "PASS two clients "..tostring(event.pivot)
end
local ok,result=pcall(run)
service:EndTest(tostring(result))
