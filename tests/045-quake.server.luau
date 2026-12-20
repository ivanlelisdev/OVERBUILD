-- Server after 045-build, then again on a fresh upgraded tower.
local p=game.Players:GetPlayers()[1]
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local base=plot.Foundation
local footing=base.Base.Footing
local reinforced=footing:GetAttribute("SocketCapacityWU")==90
assert(footing:GetAttribute("QuakeDamper")==reinforced)
local scale=reinforced and .7 or 1
local function near(a,b) assert(a and math.abs(a-b)<.001,tostring(a).." expected "..b) end
local storage=game.ServerStorage
local push=Vector2.new(.12,0)
near(base.SE:GetAttribute("DemandWU"),24)
near(base.SE.Column:GetAttribute("Health"),1)
assert(storage.RunQuake:Invoke(p,push,4501))
assert(not storage.RunGust:Invoke(p,push,4501))
assert(plot:GetAttribute("QuakeSeed")==4501 and plot:GetAttribute("QuakeForecast"))
local peak=24+10.8*scale
near(base:GetAttribute("QuakeForecastWU"),peak)
near(base.SE:GetAttribute("DemandWU"),24)
local deadline=time()+6
local east,west=false,false
repeat
    task.wait()
    local a=plot:GetAttribute("QuakePush")
    assert(not plot:GetAttribute("WindPush") and plot:GetAttribute("SolverVerified"))
    near(base:GetAttribute("TransferredWU"),96)
    if a then
        near(plot.f1:GetAttribute("QuakeMomentXZ").X,120*a.X)
        near(base:GetAttribute("QuakeMomentXZ").X,180*a.X)
        if a.X>.119*scale then
            near(base.SE:GetAttribute("DemandWU"),peak)
            east=true
        elseif a.X<0 then
            assert(base.SW:GetAttribute("DemandWU")>24)
            west=true
        end
    end
until not a or time()>deadline
assert(east and west and not plot:GetAttribute("QuakePush"))
near(base.SE:GetAttribute("DemandWU"),24)
local health=base.SE.Column:GetAttribute("Health")
assert(reinforced and health==1 or not reinforced and health<1 and health>0)
if reinforced then
    for _,key in {"NW","NE","SW","SE"} do near(base[key].Column:GetAttribute("Health"),1) end
end
return {reinforced=reinforced,peak=peak,health=health}
