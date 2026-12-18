local Players = game:GetService("Players")
local Test = game:GetService("StudioTestService")
local function check()
    local start = time()
    repeat task.wait(.25) until #Players:GetPlayers() == 4 or time()-start > 180
    assert(#Players:GetPlayers() == 4, "connected "..#Players:GetPlayers())
    local plots = assert(workspace:FindFirstChild("Plots"), "missing Plots")
    local original = {}
    local report = {}
    for round = 1, 2 do
        local seen = {}
        assert(#plots:GetChildren() == 4)
        for _, player in Players:GetPlayers() do
            local deadline = time()+20
            repeat task.wait(.1) until (player.Character and player.Character:FindFirstChild("HumanoidRootPart")) or time()>deadline
            local id = assert(player:GetAttribute("PlotId"), "missing claim")
            local plot = assert(plots:FindFirstChild(id))
            assert(not seen[id] and plot:GetAttribute("OwnerUserId") == player.UserId, "owner mismatch")
            assert(player.RespawnLocation == plot.ScaleSpawn, "wrong spawn")
            local delta = player.Character.HumanoidRootPart.Position - plot.Deck.Position
            assert(math.abs(delta.X)<32 and math.abs(delta.Z)<32, "outside "..id.." "..tostring(delta))
            if round == 1 then
                original[player] = {id, player.Character}
                table.insert(report, player.Name.."="..id)
            else
                assert(original[player][1] == id and original[player][2] ~= player.Character)
            end
            seen[id] = true
        end
        if round == 1 then
            for _,player in Players:GetPlayers() do player:LoadCharacterAsync() end
        end
    end
    return table.concat(report,", ").." | 4 stable claims, 8 characters"
end
local ok, result = pcall(check)
Test:EndTest((ok and "PASS " or "FAIL ")..tostring(result))
