# 009 · Studio scale lot

**Passed** with [009a visual evidence](009a/README.md). Open [009-test-lot.rbxlx](../../studio/009-test-lot.rbxlx) in Studio and press Play. This static fixture contains no gameplay scripts.

## Scale

The concrete deck surface is at world Y=0. The grid runs from −32 to +32 on X and Z, giving 16 cells of four studs per side. The deck extends 0.05 studs beyond each boundary under the paint. The navy measuring strips sit outside the grid.

Cyan lines cross at the origin. White lines and long ticks mark 16-stud intervals. The yellow boundary and concrete follow the [street reference](../pre-production/005-visual-reference.md). The neutral spawn sits at (8, 0, 12), two cells right and three cells toward the future road, facing +Z. Use the grid as the ruler because avatar heights vary.

## Studio checks · 18 December 2026

Started from dbad2bd with no existing place. Loaded the new XML through Studio 0.751.0.7511587 and started one local client. A temporary probe sampled the stationary avatar after six seconds.

| Check | Expected | Observed |
| --- | --- | --- |
| Grid | 17 lines per axis spaced four studs apart | All 34 coordinates checked in Studio, 34 lines replicated |
| Spawn | X=8, Z=12, facing +Z | Root (8, 2.002, 12), forward (0, 0, 1) |
| Contact | Foot within 0.05 studs of deck | Left foot bottom Y=−0.024, foot to head top 3.158 studs |
| Center ray | From (0, 10, 0) through both markings | Deck at Y=0 |
| Collision | One walking surface | XML inspection found 100 anchored parts, only Deck collidable |

## Original capture issue and manual fallback

StudioCaptureService reported capture unavailable. In the 1414 × 654 client, CaptureScreenshot returned a temporary texture that CreateEditableImageAsync could not read. StudioMCP timed out with an empty tool list. No reviewable PNG was produced.

Verify a single interactive Studio viewport PNG export first. Follow the [capture checklist](../pre-production/002-capture-checklist.md) at 1920 × 1080 with the same avatar and lighting. Since there was no previous lot, use the bare deck as the control. Run this in the Play client command bar for view A before.

```lua
local lot = workspace.TestLot
for _, folder in {lot.Grid, lot.Perimeter} do
    for _, part in folder:GetChildren() do
        part.LocalTransparencyModifier = 1
    end
end
local camera = workspace.CurrentCamera
camera.CameraType = Enum.CameraType.Scriptable
camera.FieldOfView = 60
camera.CFrame = CFrame.lookAt(Vector3.new(0, 6, 32), Vector3.new(0, 6, 0))
```

For view B use (48, 36, 64) and (0, 16, 0) as the two vectors. Repeat both views with the modifier set to 0. Save four originals and both B mobile crops. Check foot contact, axis visibility, corner joins and line flicker. Stop Play to discard camera changes.
