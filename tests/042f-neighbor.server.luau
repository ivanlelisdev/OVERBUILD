-- Disposable solo Server only. Put an anchored four-floor witness on the adjacent deck.
local plots = workspace.Plots
local source,other = plots["plot-1"],plots["plot-2"]
assert(not other:GetAttribute("OwnerUserId") and not other:FindFirstChild("Foundation"))
local shift = Vector3.new(50,0,0)
for _,name in {"Foundation","f1","f2","f3","f4"} do
    local model = source[name]:Clone()
    model:PivotTo(model:GetPivot()+shift)
    model.Parent = other
end
return "witness at X=14"
