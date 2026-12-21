-- Studio client command bar. In a fresh session open Settings, lower Music once,
-- mute and unmute Music, enable Reduce Motion, close and reopen Settings.
local gui=game.Players.LocalPlayer.PlayerGui
local s=gui.AudioSettings
assert(s.Levels.Visible and s.Evacuate.Visible)
local rows=s.Levels.Settings.Plate.Preferences
for _,v in s.Levels:GetDescendants() do if v:IsA("TextLabel") then assert(v.TextFits,v.Text) elseif v:IsA("GuiButton") then assert(math.min(v.AbsoluteSize.X,v.AbsoluteSize.Y)>=44,v.Name) end end
assert(rows.MusicMute.Base.Face.Caption.Text=="90%" and rows.ReduceMotion.Base.Face.Caption.Text=="On")
assert(math.abs(game.SoundService.OverbuildMix.Music.Volume-.9)<.001)
return "PASS "..tostring(s.AbsoluteSize)
