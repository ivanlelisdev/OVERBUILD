# 014 · Glazed bay

**Passed** · [014-glazed-bay.rbxlx](../../../studio/014-glazed-bay.rbxlx) adds a single GlazedBay model to the [Phase 013 steel bay](../../../studio/013-steel-bay.rbxlx) at 45f575c. Its six blue panes, narrow dark frames and pale sill follow the [street reference](../../pre-production/005-visual-reference.md).

![Street view of six framed blue panes behind the chevron](014-r1-A-after.png)

## Fit and verification

Each Glass pane measures 2.12 × 7.71 × 0.18 studs. Its outer face at Z=4.20 sits 0.32 studs behind the metal mullion face at Z=4.52. The sill projects to Z=4.70, leaving 0.16 studs to the diagonal braces. The two side frames step inward at the steel collars.

In Studio Play, check each pane and mullion with a front ray at Y=14 filtered to the new model. Compare pane edges with adjacent seals, seals with mullions, rails with pane tops and bottoms, and side frames with the shoes, posts and collars. Client and server both found six panes and seven mullions. Maximum fit error was 0.00000123 studs against a 0.001-stud tolerance.

For a separate coverage check, cast toward −Z from Z=6 at 0.1-stud intervals across X=−7.4 through 7.4 and Y=11.05 through 19.65. Include steel and glazing. Use temporary queryable copies of the decorative seals because ordinary placement rays ignore them. All 12,963 samples hit on each side. Remove copies after sampling. This checks visible coverage, not collision sealing.

The [steel repeat check](../013/README.md) still passed on the client with a maximum contact gap below 0.000002 studs. No test copies or scripts are saved.

## Matched Studio views

Studio 0.751.0.7511587, automatic quality, 14:00 lighting, vertical FOV 60°, HUD hidden. The same avatar stood at X=8, Z=12 facing +Z. Only GlazedBay visibility changed locally. The r1 files show the final jamb fit.

| Camera → target | Control | Glazed | Finding |
| --- | --- | --- | --- |
| A (0,6,32) → (0,6,0) | [Before](014-r1-A-before.png) | [After](014-r1-A-after.png) | Six panes remain distinct behind the pale braces at street distance. |
| Detail (16,16,27) → (0,13,3) | [Before](014-r1-Detail-before.png) | [After](014-r1-Detail-after.png) | The blue glazing sits behind the steel without cutting through the joints. |
| Rim (5,14,8) → (0,14,4) | [Before](014-r1-Rim-before.png) | [After](014-r1-Rim-after.png) | Oblique view shows the recessed edges and projecting mullions. |
| Bwide (48,36,64) → (0,2,0) | [Before](014-r1-Bwide-before.png) | [After](014-r1-Bwide-after.png) | The framed bay and chevron remain recognizable at gameplay distance. |

The [009a procedure](../009a/README.md) retains original 1920 × 1079 MCP JPEGs and normalizes the 1920 × 1080 viewport comparisons to PNG. The 800 × 450 [before](014-r1-Bwide-before-mobile.png) and [after](014-r1-Bwide-after-mobile.png) crops verify framing only.
