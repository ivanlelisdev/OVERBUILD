-- Server after 022 and 038a-safe. Repeat after bracing f1 via 044-brace.
local p=game.Players:GetPlayers()[1]
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local f=plot.f1
local gust=game.ServerStorage.RunGust
local function near(a,b) assert(a and math.abs(a-b)<.001,tostring(a).." expected "..b) end
local function trial(sign)
    local braced=f:GetAttribute("BraceStartedAt")~=nil
    local peak=braced and 15.5 or 17
    local push=Vector2.new(sign*12.8,0)
    assert(gust:Invoke(p,push,4401))
    assert(not gust:Invoke(p,push,4401))
    near(f:GetAttribute("WindForecastWU"),peak)
    near(f:GetAttribute("ReactionWU_se"),12)
    local deadline=time()+5
    local seen=false
    repeat
        task.wait()
        local wind=plot:GetAttribute("WindPush")
        if wind and wind.Magnitude>12.79 then
            seen=true
            near(f:GetAttribute("WindMomentXZ").X,sign*(braced and 7 or 10))
            near(plot.f2:GetAttribute("WindMomentXZ").X,sign*2.5)
            near(plot.Foundation:GetAttribute("WindMomentXZ").X,sign*20)
            near(f:GetAttribute(sign==1 and "ReactionWU_se" or "ReactionWU_sw"),peak)
            near(f:GetAttribute("UnbracedPeak"),17/32)
            near(f:GetAttribute("BracedPeak"),15.5/41.6)
            near(plot.Foundation:GetAttribute("TransferredWU"),48)
        end
    until not wind or time()>deadline
    assert(seen and not plot:GetAttribute("WindPush") and plot:GetAttribute("SolverVerified"))
    near(f:GetAttribute("ReactionWU_se"),12)
    return peak
end
return {east=trial(1),west=trial(-1)}
