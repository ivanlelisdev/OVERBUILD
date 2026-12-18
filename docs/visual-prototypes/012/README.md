# 012 · Foundation

**Passed** · Open [012-foundation.rbxlx](../../../studio/012-foundation.rbxlx). The Foundation model is the only addition to the [Phase 011 place](../../../studio/011-road-bend.rbxlx) at f21d0ea. It is a static scale prototype. Placement, purchase and structural simulation remain future work.

![Four concrete columns on the foundation with an avatar for scale](012-r1-Detail-after.png)

## Dimensions and interfaces

The 20 × 20 stud slab is centered at X=0, Z=−4 to keep the reference spawn clear. The entry faces +Z toward the road. The step rises to Y=0.5 and the slab to Y=1. The [street reference](../../pre-production/005-visual-reference.md) informed the pale concrete and contrasting industrial accents. The socket dimensions are prototype choices.

Each corner folder contains a plinth, bearing plate, socket, 1.8 × 1.8 stud column, capital and cap plate. The 2.06-stud square socket leaves a 0.13-stud exposed rim on each side. Four bolts sit outside that rim. The cap plates end at Y=11.

| Corner | Seat center (X, Y, Z) | Client and server separation in studs |
| --- | --- | ---: |
| NW | (−8, 1.9, −12) | 0.000000358 |
| NE | (8, 1.9, −12) | 0.000000358 |
| SW | (−8, 1.9, 4) | 0.000000358 |
| SE | (8, 1.9, 4) | 0.000000358 |

## Studio checks

In one local Play session, compare Socket.Seat and Column.Foot in world space separately on the server and client. The table reports the distance between the two attachments on each side. All four passed the 0.001-stud tolerance. Up and look vectors agreed within 0.001. Each component shared the intended X/Z center and its bottom met the previous top within 0.001 studs. Downward rays hit every cap at Y=11.

The client and server retained 34 grid lines, 308 coastline descendants and 357 road descendants. Downward probes at the step and spawn hit Entry and Deck respectively. The center probe now hits Slab.

## Matched views

Studio 0.751.0.7511587, automatic quality, 14:00 lighting, 60° vertical FOV, HUD hidden. The stationary avatar faced +Z at X=8, Z=12. Before views hide only Foundation locally. The r1 label identifies this commit’s place. The [009a procedure](../009a/README.md) retains original 1920 × 1079 JPEGs alongside normalized 1920 × 1080 PNGs from the 1920 × 1080 viewport.

| Camera → target | Control | Foundation | Finding |
| --- | --- | --- | --- |
| A (0,6,32) → (0,6,0) | [Before](012-r1-A-before.png) | [After](012-r1-A-after.png) | The step is centered and the avatar stands clear. |
| Detail (20,15,21) → (0,4,−4) | [Before](012-r1-Detail-before.png) | [After](012-r1-Detail-after.png) | Four distinct supports frame an open slab. |
| Rim (11,3.8,8) → (8,1.6,4) | [Before](012-r1-Rim-before.png) | [After](012-r1-Rim-after.png) | The southeast pier sits flush inside the socket rim with visible bolt clearance. |
| Top (0,36,−3.99) → (0,0,−4) | [Before](012-r1-Top-before.png) | [After](012-r1-Top-after.png) | Corner positions repeat at four grid intervals. |
| Bwide (48,36,64) → (0,2,0) | [Before](012-r1-Bwide-before.png) | [After](012-r1-Bwide-after.png) | All four columns remain distinct at gameplay distance. |

The 800 × 450 [before](012-r1-Bwide-before-mobile.png) and [after](012-r1-Bwide-after-mobile.png) crops retain the entire foundation. They check framing only.
