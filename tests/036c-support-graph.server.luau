-- Solo Server. Inputs are validated structural records, not scene descendants.
local build = require(assert(game.ServerScriptService:FindFirstChild("SupportGraph"), "missing graph"))
local levels = {base = 0, west = 1, east = 1, roof = 2}
local edges = {
    {id="foot", from="base", point=Vector2.zero},
    {id="w", from="west", to="base", point=Vector2.zero},
    {id="e", from="east", to="base", point=Vector2.xAxis},
    {id="top", from="roof", to="east", point=Vector2.xAxis},
}
local link = {kind="decoration", a="west", b="east"}
local function independent(links)
    local g = build(levels, edges, links).byBay
    assert(g.west ~= g.east and g.west.grounded and g.east.grounded and g.roof.grounded)
    assert(#g.west.edges == 1 and #g.east.edges == 1)
end
independent({link})
independent({})
table.remove(edges, 3)
local split = build(levels, edges, {link}).byBay
assert(split.west.grounded and not split.east.grounded and not split.roof.grounded)
link.kind = "rigid"
local joined = build(levels, edges, {link}).byBay
assert(joined.east == joined.west and joined.roof.grounded)
table.insert(edges, {id="cycle", from="east", to="roof", point=Vector2.zero})
assert(not pcall(build, levels, edges, {}))
return "PASS independent bays, decoration removal, isolated gap, rigid joint, cycle rejection"
