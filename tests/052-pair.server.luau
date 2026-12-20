-- Disposable Edit only. Inject this Script into ServerScriptService.
local test=game:GetService("StudioTestService")
local plot=workspace.Plots["plot-1"]
local signal=Instance.new("RemoteEvent")
signal.Name="Test052"
local ready,results={},{}
signal.OnServerEvent:Connect(function(p,status)
    if status=="ready" then ready[p]=true else results[p]=status end
end)
signal.Parent=game.ReplicatedStorage
local function run()
    local deadline=time()+85
    local function waitFor(f,why)
        repeat task.wait(.1) until f() or time()>deadline
        assert(f(),why)
    end
    local players=game.Players
    waitFor(function()
        local list=players:GetPlayers()
        return #list==2 and ready[list[1]] and ready[list[2]] and plot:GetAttribute("FloorCount")==3
    end,"client setup timeout")
    local list=players:GetPlayers()
    local car=plot.Passenger
    local roots={}
    for i,p in list do
        roots[i]=p.Character.HumanoidRootPart
        roots[i].CFrame=CFrame.new(car.Landings.Call0.Position+Vector3.new(i==1 and -3 or 1,0,-2))
    end
    task.wait(.8)
    signal:FireAllClients()
    waitFor(function() return results[list[1]] and results[list[2]] end,"no rider responses")
    for _,p in list do assert(results[p]=="BOARDING",tostring(results[p])) end
    waitFor(function() return car:GetAttribute("Moving") end,"no movement")
    task.wait(.65)
    local a,b=roots[1],roots[2]
    assert(a.Anchored and b.Anchored and math.abs(a.Position.Y-b.Position.Y)<.1,"not together")
    assert(a.Position.Y>4 and math.abs((a.Position-b.Position).Magnitude-3.5)<.1,"seat spacing")
    waitFor(function() return not a.Anchored and not b.Anchored end,"release")
    task.wait(.6)
    local dest=plot.f2.Deck.Deck.Position
    for _,root in roots do assert((root.Position-dest).Magnitude<5,"missed F2 "..tostring(root.Position)) end
    assert(plot:GetAttribute("OperatingFloorCount")==3)
    return "PASS F2 of 3, spacing 3.5, released "..tostring(a.Position).." and "..tostring(b.Position)
end
local ok,result=pcall(run)
test:EndTest(tostring(result))
