-- Run once in Studio Edit on a disposable S13 copy. Discard edits after testing.
-- The server-only adapter supplies storage for this fixture, never transaction logic.
local scriptUnderTest = game.ServerScriptService.CommitFloor
local source = scriptUnderTest.Source
assert(not source:find("T12Session"))
local pos = assert(source:find("local recoveryCue =",1,true))
local adapter = [==[
do
    assert(game:GetService("RunService"):IsStudio())
    local http = game:GetService("HttpService")
    local bridge = Instance.new("BindableFunction")
    bridge.Name = "T12Session"
    local loaded = false
    bridge.OnInvoke = function(player,raw)
        local state = assert(sessions[player])
        local plot = state.plot
        assert(state.height==2 and state.design.f1.use=="generator" and state.design.f2.use=="generator")
        local floor = state.builtFloors.f2
        if not raw then
            assert(floor.lostPaid and not floor.inInventory)
            local health = {}
            for corner,post in floor.posts do health[corner]=post:GetAttribute("Health") end
            return http:JSONEncode({
                owner=player.UserId, plot=plot.Name, cash=player:GetAttribute("Cash"),
                due=state.salvage, sequence=state.cueSequence or 0, design=state.design,
                paid=floor.paid, lost=floor.lostPaid, operating=floor.inInventory,
                first=state.firstBreak, health=health,
            })
        end
        local saved = http:JSONDecode(raw)
        assert(not loaded and not state.firstBreak and floor.inInventory and not floor.lostPaid)
        assert(saved.owner==player.UserId and saved.plot==plot.Name)
        assert(saved.lost and saved.operating==false and saved.paid==floor.paid)
        assert(type(saved.due)=="number" and type(saved.cash)=="number")
        for key,design in state.design do
            local record = saved.design[key]
            assert(record.use==design.use and record.grid.level==design.grid.level)
            for corner in corners do assert(record.support[corner]==design.support[corner]) end
        end
        for corner in corners do assert(saved.health[corner]==0) end
        loaded = true
        -- Install the old loss before health callbacks run. Loading is not a new drop.
        state.design, state.firstBreak = saved.design, saved.first
        state.salvage, state.cueSequence = saved.due, saved.sequence
        floor.paid, floor.lostPaid, floor.inInventory = saved.paid, saved.lost, saved.operating
        player:SetAttribute("Cash",saved.cash)
        plot:SetAttribute("SalvageDue",saved.due)
        plot:SetAttribute("FirstBreakCause",saved.first.cause)
        plot:SetAttribute("FirstBrokenPost",saved.first.id)
        for corner,post in floor.posts do post:SetAttribute("Health",saved.health[corner]) end
        publishConnections(state)
        task.wait(.5)
        assert(state.salvage==saved.due and not floor.inInventory)
        assert(#game.ServerStorage.DropHistory:Invoke(plot)==0,"reload emitted a new drop")
        return {cash=player:GetAttribute("Cash"),due=state.salvage,power=plot:GetAttribute("Power")}
    end
    bridge.Parent = game.ServerStorage
end
]==]
scriptUnderTest.Source = source:sub(1,pos-1)..adapter..source:sub(pos)
return "T12 adapter installed in Edit only"
