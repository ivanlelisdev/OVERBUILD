-- Disposable Studio Edit only. Isolate height transitions without changing the saved place.
assert(game:GetService("RunService"):IsStudio() and not game:GetService("RunService"):IsRunning())
local s=game.ServerScriptService.CommitFloor
local code,n=s.Source:gsub("local GROUP_WU = 4 %* 32","local GROUP_WU = 4 * 100")
assert(n==1)
s.Source=code
return n
