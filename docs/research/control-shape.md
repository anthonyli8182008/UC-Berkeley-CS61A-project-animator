# Control shape, stroke, and type

The lamp, the field, and the rule that `#ff8300` stays on the drawing are unchanged. This note is about the controls, which were still reading as browser widgets: 2 px corners on 44 px buttons, a 2 px button stroke beside a 1 px slider stroke, and a slider with no filled side.

## What the systems actually specify

Apple’s Human Interface Guidelines, buttons: a control needs a hit region of at least 44×44 pt, a press state, and the same size across a set of choices. Style, not size, marks the preferred action. “In general, prefer circular or capsule-shape buttons.” Corners that feel pinched are called out as a defect in the 2025 design-system session: large controls use a capsule, whose radius is half the height. On macOS, the smaller inspector sizes stay rounded rectangles; a 44 pt control is the large size.

Apple, sliders: as the value changes, the portion of the track between the minimum and the thumb fills with color. The same 2025 session says sliders and switches share the capsule.

Apple, typography: use the system face (San Francisco on Apple systems). Minimize the number of typefaces. Hierarchy is weight, size, and color. Avoid light weights at interface sizes. macOS body text defaults to 13 pt. The interface here stays at 14 px, which is already the size that carries the 4.5:1 text requirement in full, set in `system-ui` so Windows gets Segoe UI and macOS gets SF.

Fluent 2, shapes: a pill is the shape for a slider track. Rectangular controls use a corner radius by size: 4 px is the default, 8 px is the large button, 2 px is only for pieces under 32 px. Stroke tokens are 1, 2, 3, and 4 px, and the weight is chosen so the line looks the same on a small shape and a large one. Fluent’s web slider is a 4 px capsule track, a 20 px circular thumb, and a filled portion up to the thumb.

Material 3’s current expressive slider is a different object: a 16 dp track and a 4 dp handle. That is a mobile expressive component, not a compact desktop band. The track ends are still fully round.

## What that means here

Every 44 px control in the band — Play, Pause, Reset, Code, Hide, and the drawing menu — is a capsule. Radius is half the height. The sheet, the page, and the editor stay square. They are the room, not controls.

Outlined controls share one stroke: 1 px `#a7a49e`. The active transport button does not grow a second pixel and does not change size. It is the filled control: `#f3efe6` with `#240d00` text at weight 600, the same light the slider uses for the side that has been set. The others stay outlined. Pressing uses `#3a1900` on an outlined button and `#a7a49e` on the filled one. Hover applies only when the pointer can hover, and it does not turn the filled button into the outline color.

The slider stays a native range input. The track is a 6 px capsule. The empty side is `#7e7b77`, the `#f3efe6` chromaticity scaled to relative luminance 0.199, which is 3.48:1 on the panel `#441e00`. The filled side, from the minimum to the thumb, is `#f3efe6`, 3.67:1 on that track. `#a7a49e` cannot be the fill: against a track light enough to see on the panel it is only about 1.69:1. `#ff8300` stays off the controls. The thumb is a 22 px disc of `#f3efe6` with a 1 px `#240d00` ring, the same stroke weight as the buttons, so the disc stays visible on both the fill and the empty track. The number beside the slider remains the exact value. `font-variant-numeric: tabular-nums` keeps that number from shifting as it changes.

Sources: Apple Human Interface Guidelines, Buttons, Sliders, and Typography; Apple, “Get to know the new design system,” WWDC25 session 356; Microsoft Fluent 2, Shapes, and the Fluent web slider styles; Material Design 3, Sliders, specifications.
