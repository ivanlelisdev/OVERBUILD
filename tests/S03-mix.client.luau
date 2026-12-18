-- Studio Client only. Begin with all five levels at 100%.
local mix = assert(game.SoundService:FindFirstChild("OverbuildMix"), "Missing mix")
for _, name in {"Master", "Music", "Effects", "Ambience", "Warnings"} do
    assert(mix[name]:IsA("AudioFader") and mix[name].Volume == 1)
    assert(mix[name].Route.Connected)
end
local names = {"Music", "Effects", "Ambience", "Warnings"}
local function connect(source, target, parent)
    local wire = Instance.new("Wire")
    wire.SourceInstance = source
    wire.TargetInstance = target
    wire.Parent = parent
end
local function scene(name)
    local folder = Instance.new("Folder", workspace)
    folder.Name = name
    local meter = Instance.new("AudioAnalyzer", folder)
    connect(mix.Master, meter, folder)
    local players = {}
    for _, channel in names do
        local p = Instance.new("AudioPlayer", folder)
        p.Asset = "rbxasset://sounds/volume_slider.ogg"
        p.Volume = 0.1
        p.Looping = true
        connect(p, mix[channel], p)
        players[channel] = p
    end
    local deadline = time() + 5
    for _, p in players do
        while not p.IsReady and time() < deadline do task.wait() end
        assert(p.IsReady, "Missing Studio probe")
    end
    return folder, players, meter
end
local folder, players, meter = scene("Lot")
local log = {}
local function peak(event)
    task.wait(0.25)
    local value = 0
    local start = time()
    repeat
        task.wait()
        value = math.max(value, meter.PeakLevel)
    until time() - start >= 0.9
    table.insert(log, {event, value})
    return value
end
for _, name in names do
    local p = players[name]
    p:Play()
    local full = peak(name)
    assert(full > 0.001, name .. " silent")
    mix[name].Volume = 0
    assert(peak(name .. " muted") < 0.0001)
    mix[name].Volume = 1
    p:Stop()
end
for _, p in players do p:Play() end
assert(peak("four voices") > 0.001)
mix.Master.Volume = 0
assert(peak("master muted") < 0.0001)
folder:Destroy()
folder, players, meter = scene("Tower")
for _, p in players do p:Play() end
assert(peak("new scene muted") < 0.0001)
mix.Master.Volume = 1
assert(peak("restored") > 0.001)
folder:Destroy()
return game:GetService("HttpService"):JSONEncode(log)
