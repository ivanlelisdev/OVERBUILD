-- Inject into ServerScriptService in disposable Edit. Start two StudioTestService clients.
local service=game:GetService("StudioTestService")
local plot=workspace.Plots["plot-1"]
local report=Instance.new("RemoteEvent")
report.Name="Check042h"
local seen={}
local count=0
report.OnServerEvent:Connect(function(player,raw)
    if seen[player] or raw~=plot:GetAttribute("BreakSnapshot") then return end
    seen[player]=true
    count+=1
end)
report.Parent=game.ReplicatedStorage
local function run()
    local deadline=time()+50
    repeat task.wait(.1) until plot:GetAttribute("FloorCount")==3 or time()>deadline
    assert(plot:GetAttribute("FloorCount")==3,"build timeout")
    for _,post in plot.f2:GetDescendants() do
        if post.Name=="Post" then post:SetAttribute("Health",0) end
    end
    repeat task.wait(.1) until count==2 or time()>deadline
    assert(count==2,"reports "..count)
    local event=game.ServerStorage.DropHistory:Invoke(plot)[1]
    assert(#event.failed==4 and #event.survivors==1 and event.survivors[1]=="f1")
    service:AddPlayers(1)
    repeat task.wait(.1) until count==3 or time()>deadline+20
    assert(count==3,"late join missing")
    return "PASS owner, observer, late join "..plot:GetAttribute("BreakSnapshot")
end
local ok,result=pcall(run)
service:EndTest(tostring(result))
