-- Arm on Client after 045-build. Run 045-quake on Server, then read again.
local mix=game.SoundService.OverbuildMix
local plot=workspace.Plots[game.Players.LocalPlayer:GetAttribute("PlotId")]
local warning=assert(mix:FindFirstChild("QuakeWarning"),"missing quake warning")
local action,low=mix.QuakeAction,mix.QuakeRumble
local result=warning:GetAttribute("Samples")
if result then assert(result:find("PASS"),result) return result end
assert(warning.IsReady and action.IsReady and low.IsReady)
local function run()
    local endAt=time()+40
    local function waitFor(test)
        repeat task.wait() assert(time()<endAt,"timeout") until test()
    end
    waitFor(function() return warning.IsPlaying end)
    local start=time()
    assert(plot:GetAttribute("QuakeForecast") and not low.IsPlaying)
    waitFor(function() return not warning.IsPlaying end)
    waitFor(function() return warning.IsPlaying end)
    local second=time()-start
    assert(not low.IsPlaying)
    waitFor(function() return low.IsPlaying and action.IsPlaying end)
    local onset=time()-start
    assert(onset>.75 and not plot:GetAttribute("QuakeForecast") and not warning.IsPlaying)
    local quiet=low.Volume
    assert(quiet>0 and action.Volume>quiet)
    waitFor(function() return not action.IsPlaying and low.Volume>quiet end)
    local release=time()-start
    assert(not mix.Wind.IsPlaying)
    waitFor(function() return not plot:GetAttribute("QuakePush") end)
    task.wait(.1)
    assert(not low.IsPlaying and not action.IsPlaying and not warning.IsPlaying)
    return string.format("PASS second %.3f action+rumble %.3f duck %.3f release %.3f calm %.3f",second,onset,quiet,release,time()-start)
end
task.defer(function()
    local ok,log=pcall(run)
    warning:SetAttribute("Samples",tostring(log))
end)
return "armed"
