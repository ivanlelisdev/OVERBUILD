-- Fresh solo Client after 055g setup. Run before the server fixture.
local player=game.Players.LocalPlayer
local plot=workspace.Plots[player:GetAttribute("PlotId")]
local bay=plot.f1
local post=bay.Front.SteelBay.West.Post
local shoe=post.Parent.Shoe
local foot=plot.Foundation.SW
local hud=player.PlayerGui.ExplorationHUD.Bar
local r=game.ReplicatedStorage
local function now() return workspace:GetServerTimeNow() end
local function log(message)
    hud:SetAttribute("Trace",(hud:GetAttribute("Trace") or "")..string.format("%.3f %s\n",now()-plot:GetAttribute("DiagStart"),message))
end
local function run()
    local mode=plot:GetAttribute("DiagCase")
    local start=plot:GetAttribute("DiagStart")
    local function waitUntil(t)
        repeat task.wait() until now()-start>=t
    end
    local function brace()
        local code=r.BraceBay:InvokeServer(plot.Name,1,plot:GetAttribute("SupportRevision"))
        log("brace "..code)
        assert(code=="BRACED",code)
    end
    local function upgrade()
        local result=r.UpgradeFooting:InvokeServer("foot",plot.Name,80)
        log("upgrade "..result.code)
        assert(result.code=="COMMITTED")
    end
    log(hud.Stability.Text)
    if mode=="control" or mode=="footControl" then return end
    waitUntil(.45)
    brace()
    if mode=="column" or mode=="foot" then
        waitUntil(1.5)
        upgrade()
        if mode=="column" then
            waitUntil(2.5)
            local result=r.ReworkJoint:InvokeServer("joint",plot.Name,shoe:GetAttribute("SocketId"),shoe:GetAttribute("ReworkCost"))
            log("rework "..result.code)
            assert(result.code=="COMMITTED")
        end
    end
end
local connection
connection=hud.Stability:GetPropertyChangedSignal("Text"):Connect(function()
    if hud.Stability.Text:find("Overload") then
        connection:Disconnect()
        task.spawn(run)
    end
end)
return "armed"
