-- Client after 022, before buying the first office.
local b=game.Players.LocalPlayer.PlayerGui.QuickBuild.Dock.Preview
local input=game:GetService("UserInputService"):CreateVirtualInput()
local pos=b.AbsolutePosition+b.AbsoluteSize/2+game:GetService("GuiService"):GetGuiInset()
input:SendTouch(1,Enum.UserInputState.Begin,pos)
task.wait(.1)
input:SendTouch(1,Enum.UserInputState.End,pos)

local rig = workspace.PlotCrane
local plot = workspace.Plots[game.Players.LocalPlayer:GetAttribute("PlotId")]
local count, deadline = 0, time()+8
repeat
    task.wait()
    if rig:FindFirstChild("Payload") then
        local slab = rig.Payload.Slab
        local v = rig.CraneBoom.Hoist.Pulley.Position - slab.Position
        assert(math.abs(v.X)<.001 and math.abs(v.Z)<.001)
        assert(math.abs(slab.Size.X-34.8)<.001)
        assert(math.abs(slab.Position.X-plot.Deck.Position.X)+slab.Size.X/2<32)
        count += 1
    end
until time()>deadline or rig:GetAttribute("State")=="Seated"
assert(count>1 and rig:GetAttribute("State")=="Seated")
assert((rig.Payload.Slab.Position-workspace.FloorPreview.Deck.Header.Position).Magnitude<.001)
return "PASS seated, samples "..count
