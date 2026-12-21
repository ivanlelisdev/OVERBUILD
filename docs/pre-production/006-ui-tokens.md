# 006 · UI tokens

## Rivet R1 (055c)

Use [Rivet](../../studio/Rivet.luau) and the [Studio samples](../visual-prototypes/055c/README.md). FredokaOne replaces the mockup web font. Use 22 px titles, 19 px action labels, 17 px cards and 14-18 px supporting text. Use 3 px ink rims, inset highlights, checker plate, rounded corners and a white focus ring. Keep text with icons and 44 px minimum hit areas.

| Role | sRGB | Contrast against backing |
|---|---|---|
| White on ink or panel | #FFFFFF on #151523 or #26263C | 18.05 or 14.74 |
| Build and warning symbol | #FFDC40 | 13.38 on ink, 10.92 on panel |
| Income | #8AFA58 | 11.16 on panel |
| Overload and caution labels | #FF9B99 and #FFCD8E | 7.30 and 10.09 on panel |

Relative luminance ratios use solid interiors. White action text has a 2.5 px ink outline over colored faces. Use #49CAFF for plans, #C18EFF for milestones, #FF9F26 for caution and #FF4843 for overload gauges. Mix warning colors 48% toward white for text. Disabled #5F667F and pending #3B4D77 remove activation and selection. Keep numbers above 100% visible.

## Legacy comparison

Keep the world visible around a compact, opaque navy panel. The warning names the risk and location. The yellow button names the action. Use the [street reference](005-visual-reference.md) for environmental context and [Development Bible V3](../references/development-bible-v3.md) for action colors.

![The same triangular Overload warning, Floor 12 · East location and yellow Brace button on bright clouds and a steel girder](006-legibility.svg)

## Color and shape

| Token | Value | Use |
| --- | --- | --- |
| panel | `#081B36` | Solid backing, action text and exclamation mark |
| ink | `#FFFFFF` | Warning, location and 2 px outer rim |
| action | `#FFD133` | Filled rectangle with a centered verb |
| caution | `#FF994D` | 32 × 28 px triangle with an exclamation mark beside the written risk |

The dark panel defines the edge against white clouds. The white rim defines it against steel. Keep the triangle, risk word and location together even in monochrome. The location is an example, not a fixed target.

## Type and spacing

| Token | Static specimen at 1× |
| --- | --- |
| label | Segoe UI Bold, 18 px for the risk and action |
| location | Segoe UI Semibold, 16 px with 21 px between text baselines |
| panel box | 312 × 80 px, 12 px corner radius, 16 px outer padding including rim |
| action box | 100 × 48 px, 8 px corner radius, 8 px minimum separation from text |
| spacing | 4 px base unit, 8 px between symbol and text |

Keep the panel within safe areas and clear of movement controls. If labels grow, wrap the location and expand the panel or move the action below it. Preserve the full warning and target size. Match the specimen by measured text fit when selecting a Studio font.

## Static acceptance

Open the [comparison](006-legibility.svg) at 720 × 240 with 100% zoom. Each 360 px half uses the same alert. Check that “Overload”, “Floor 12 · East”, the exclamation mark and “Brace” are fully visible and separated. Target at least 4.5:1 for text and 3:1 for the symbol.

The Chrome render passed visual inspection. Comparing x=36–323, y=82–157 with the same region 360 px right yielded identical pixels. Using relative sRGB luminance and (lighter + 0.05) / (darker + 0.05), white on navy measured 17.21:1, navy on yellow 11.82:1 and orange against navy 8.13:1.

These are illustrative cloud and steel backgrounds. **Awaiting Studio** for actual font metrics, mobile safe areas and [matched gameplay captures](002-capture-checklist.md).
