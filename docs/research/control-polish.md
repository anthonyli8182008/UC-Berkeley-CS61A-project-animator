# Polishing the controls

The sheet, the type, and the lamp colors are already decided in `docs/plan/plan.md`. This note is why the buttons, the menu, and the sliders had to stay native elements, and why a painted thumb has to clear a contrast test. The shape of those controls — capsules, one stroke weight, a filled slider — is `docs/research/control-shape.md`. The 2 px corners and the hollow rail described in an earlier pass of this note were replaced there.

## What was unfinished

On Windows, `accent-color` does not replace the range control. Chrome’s form guidance says `accent-color` is not a complete slider styling API: the thumb, the track, and the fill stay user-agent-dependent. In this browser the result was a light gray rail and a pale knob on the amber band. The closed `select` drew the operating system’s arrow. A border that changes width changes the used width of a `width: auto` button even under `box-sizing: border-box`, so the active control must not gain a pixel.

## What has to stay

Chrome’s slider guide and the MDN `appearance` page say the same thing: keep the native `input` and the native `select`. `appearance: none` removes the platform paint and leaves the keyboard, the click-on-track behavior, the popup, and the accessible name in place. Rebuilding either control from other elements would take those on by hand. `base-select` is not the route: MDN marks the customizable select as not baseline, and it opts out of the native popup.

Once the author paints the thumb and the track, WCAG 2.2 1.4.11 applies. The exception is only for parts whose appearance the user agent still determines. The thumb is the part that identifies a slider, and it has to clear 3:1 against the colors it actually touches. The focus ring stays a 2 px `#f3efe6` outline, because a `box-shadow` ring is forced to `none` in forced-colors mode. Hover fills stay inside `@media (hover: hover)` so a tap does not leave the pressed fill stuck.

## Why the track is not the text color

The panel is `#441e00`, relative luminance 0.0216. A color darker than the panel cannot reach 3:1 against it. `#a7a49e` on the panel is 5.90:1, but that same ink on a track light enough to see against the panel is only about 1.69:1, so it cannot be both the fill and the thumb. The track color and the filled side are chosen in `docs/research/control-shape.md` so each pair clears about 3:1. The number beside the slider stays the exact value.

The select keeps its native popup. `appearance: none` removes only the platform arrow, and a chevron in `#a7a49e` is drawn as a background image. Hover changes `background-color` only, so the chevron stays.

Sources: Chrome, “Slider” and “Browser UI theming,” `developer.chrome.com/docs/modern-web-guidance`; MDN, `appearance`; W3C, Understanding Success Criterion 1.4.11 (WCAG 2.2); the contrast figures already printed in `docs/plan/plan.md`.
