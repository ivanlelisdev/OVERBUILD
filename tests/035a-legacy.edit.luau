-- Studio Edit command. Run the actual server default and replay branch against old records.
local source = game.ServerScriptService.CommitFloor.Source
local default = assert(source:match("local function placementQuality.-\nend\n"))
local replay = assert(source:match("local receipt = previous.result.-return receipt"))
local fixture = Instance.new("ModuleScript")
fixture.Source = default .. "\nreturn function(state, previous)\n" .. replay .. "\nend"
local read = require(fixture)
fixture:Destroy()
local old = {damage = {sw = "damaged"}, finish = "glass"}
local state = {builtFloors = {f1 = old, f2 = {originalQuality = 0.98}}}
local function receipt(id)
    return read(state, {result = {code = "COMMITTED", floorId = id, bonus = 6}})
end
assert(receipt("f1").originalQuality == 1 and old.originalQuality == 1)
assert(old.damage.sw == "damaged" and receipt("f1").bonus == 6)
assert(receipt("f2").originalQuality == 0.98)
assert(receipt("removed").originalQuality == 1 and state.builtFloors.removed == nil)
assert(read(state, {result = {code = "MISSED"}}).originalQuality == nil)
return "PASS legacy default, existing quality, missing floor and rejected receipt"
