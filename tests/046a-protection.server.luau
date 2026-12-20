-- Solo server after 022 and 038a-safe, in a fresh session.
local p=game.Players:GetPlayers()[1]
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local s=game.ServerStorage
for _,event in {s.RunScheduledGust,s.RunScheduledQuake} do
    assert(event:Invoke(p,Vector2.new(.12,0),4601)==false)
end
assert(not plot:GetAttribute("WindForecast") and not plot:GetAttribute("QuakeForecast"))
assert(s.CompleteOnboarding:Invoke(p))
assert(s.RunScheduledQuake:Invoke(p,Vector2.new(.12,0),4602))
assert(plot:GetAttribute("QuakeForecast"))
return "both paused, quake resumed"
