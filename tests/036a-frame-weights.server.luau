-- Run on Server in solo Play.
local weights = require(assert(game.ServerScriptService:FindFirstChild("FrameWeights"), "missing FrameWeights"))
local floor = {use = "office"}
for material, frame in {concrete = 6, steel = 5.1, reinforcedConcrete = 6.9} do
    floor.frameMaterial = material
    for _, finish in {"glass", "industrial", "eco-modern"} do
        floor.finish = finish
        for use, contents in {office = 4, residential = 6, retail = 8, generator = 18, structural = 10} do
            floor.use = use
            local total, ownFrame = weights.calculate(floor)
            assert(math.abs(ownFrame - frame) < 1e-6, material)
            assert(math.abs(total - frame - contents) < 1e-6, use .. finish)
        end
    end
end
assert(weights.calculate({use = "office"}) == 10)
return "PASS 45 combinations and default office"
