-- Solo Server. T10 removes both references to one physical post.
local scripts = game.ServerScriptService
local build = require(scripts.SupportGraph)
local transfer = require(scripts.LoadTransfer)
local feet = require(scripts.FootingDemand)
local verify = require(assert(scripts:FindFirstChild("VerifyLoads"), "missing conservation gate"))
local V = Vector2.new
local levels = {base=0, west=1, east=1}
local joints = {{kind="rigid", a="west", b="east"}}
local mass = {west={frame=6, contents=4}, east={frame=6, equipment=18}}
local centers = {west=V(.5,.25), east=V(1.5,.625)}
local function near(a,b)
    assert(math.abs(a-b) < .001, tostring(a) .. " expected " .. b)
end
local function fixture(broken)
    local contacts = {}
    for x=0,2 do
        for z=0,1 do
            local id = x.."/"..z
            local point = V(x,z)
            table.insert(contacts, {id="foot/"..id, from="base", point=point})
            if broken and id == "1/0" then continue end
            for _, bay in {"west","east"} do
                if x == 1 or (x == 0 and bay == "west") or (x == 2 and bay == "east") then
                    table.insert(contacts, {id=id, from=bay, to="base", point=point})
                end
            end
        end
    end
    local graph = build(levels, contacts, joints)
    local group, base = graph.byBay.west, graph.byBay.base
    assert(group == graph.byBay.east and #group.edges == (broken and 5 or 6))
    local result = transfer(graph, mass, centers)
    local load = result.loads[group]
    local sockets, residual = feet.resolve(base, result.loads[base])
    local function validate()
        verify(graph, mass, centers, result, sockets, residual)
    end
    validate()
    if broken then assert(load.reactions["1/0"] == nil) else assert(load.reactions["1/0"] > 0) end
    local function check(edges, reactions)
        local w,x,z = 0,0,0
        for _, edge in edges do
            local r = reactions[edge.id]
            assert(r >= 0)
            w += r
            x += r*edge.point.X
            z += r*edge.point.Y
        end
        near(w,34)
        near(x,41)
        near(z,17.5)
    end
    check(group.edges, load.reactions)
    check(base.edges, sockets)
    assert(result.foundation.count == 4)
    for bay, samples in mass do
        for kind, wu in samples do near(result.foundation.samples[bay.."/"..kind],wu) end
    end
    local function corrupt(t, key, delta)
        local old = t[key]
        t[key] += delta
        assert(not pcall(validate), "accepted invalid " .. key)
        t[key] = old
    end
    -- Exercise both sides of the 0.001 absolute and 0.01% relative bounds.
    local original = result.foundation.total
    result.foundation.total = original + .0033
    result.foundation.samples["east/frame"] += .0009
    validate()
    result.foundation.total = original
    result.foundation.samples["east/frame"] = 6
    corrupt(result.foundation, "total", .0035)
    corrupt(result.foundation.samples, "east/frame", .0011)
    corrupt(result.foundation.samples, "east/frame", 6)
    corrupt(sockets, "foot/0/0", 0/0)
    corrupt(load.reactions, "0/0", .004)
    for _, id in {"2/0","0/1"} do
        local r = load.reactions
        local a,b = r["0/0"], r[id]
        r["0/0"], r[id] = a-.1,b+.1
        assert(not pcall(validate), "missed moment drift")
        r["0/0"], r[id] = a,b
    end
    validate()
end
fixture(false)
fixture(true)
local graph = build({base=0, west=1}, {
    {id="only",from="west",to="base",point=V(0,1)},
    {id="foot",from="base",point=V(0,0)},
}, {})
local input = {west=mass.west}
local result = transfer(graph,input,centers)
local sockets,residual = feet.resolve(graph.byBay.base,result.loads[graph.byBay.base])
verify(graph,input,centers,result,sockets,residual)
local offset = result.loads[graph.byBay.west].residual
near(offset.X,5)
near(offset.Y,-7.5)
near(residual.Y,10)
return "PASS T10 6 to 5 posts, 34 WU, four samples, moments 41/17.5, residual and invalid fixtures"
