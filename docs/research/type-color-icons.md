# Type, color, and icons

The lamp on the drawing is unchanged. The chrome’s accent, and why `#feece6` is no longer that accent, is `docs/research/accent.md`. This note is about why the chrome still looked unfinished before that: one size of type, neutrals that were not on the lamp’s hue, and marks with no shared drawing.

## What else had to be read

Typography, color, contrast, icons, and animated icons were the brief. Four neighboring topics decide those, so they were read with them.

- Hierarchy inside one family. A second typeface would be a new voice beside the sheet. Size, weight, and one quieter lightness do the ranking.
- Where a second text lightness is allowed to sit. It has to clear 4.5:1 on the field and the panel, and it must not be used on a button, where it fails.
- Icon meaning. A mark without a word is a guess, including for Play.
- Motion that answers a control, and the system setting that asks for less of it. A looping icon is not a control.

## Type

Apple’s Human Interface Guidelines, Typography: use the system face, keep the number of faces small, and make hierarchy with weight, size, and color. Avoid ultralight, thin, and light weights. macOS body text defaults to 13 pt and the floor is 10 pt. San Francisco’s symbol font is sized in the same points as the text it sits beside, and its weight matches that text.

This page stays on `system-ui` and `ui-monospace`. No downloaded face, no serif, no uppercase, no tracked small caps. The scale is three steps of the system face, which is the hierarchy the guidelines ask for and the previous single 14 px size did not have:

- 16 px, weight 600: the column title, “Drawing code.”
- 14 px, weight 500: labels and controls. Weight 500 is Medium, the first step above Regular that the guidelines still call legible. The active transport label stays 600.
- 13 px, weight 400: the turn sentence, the editor hint, built-in descriptions, and the program. Thirteen is the macOS default, and it is the size the program already uses. Line height on those sentences is 1.45. Control labels stay on one line.

Changing numbers use tabular figures so the label does not shift.

## Color

Material 3 builds a neutral palette on the source hue and then assigns tones. A neutral with no hue in it reads as a different material from the room. The text `#a7a49e`, the track `#7e7b77`, and the paper `#f3efe6` were lightnesses of a cool off-white. They are now the same lightnesses mixed, in linear light, with the lamp `#ff8300` at chroma 0.20, then scaled back to the luminance they already had. WCAG contrast uses luminance only, so the ratios do not move.

| Role | Hex | Luminance | Contrast that has to hold |
| --- | --- | --- | --- |
| Text, icon, outlined border | `#aea29e` | 0.372 | 7.46 on the field, 5.90 on the panel, 5.33 on the button, 4.81 on hover, 6.40 on the active line |
| Sentences that are not controls | `#9e938f` | 0.300 | 6.18 on the field, 4.89 on the panel. 4.42 on the button fill, so it is not a button color |
| Slider track, reference border | `#837976` | 0.199 | 3.48 on the panel |
| Slider thumb | `#feece6` | 0.865 | The handle. The accent pairings are in `docs/research/accent.md` |

`#ff8300` is the accent on the playing transport, the slider’s filled side, the current drawing, focus, and hover. The figures for those pairings are in `docs/research/accent.md`. The error border stays `#e25c4a`.

## Contrast

WCAG 2.2 1.4.3: ordinary text, including text on hover, is 4.5:1. 1.4.11: the boundary and the icon that identify a control are 3:1 against the adjacent color, and a thin stroke is fainter on screen than its hex, so the stroke is 1.75 px inside a 16 px box rather than a hairline. 2.4.13: the focus ring stays a 2 px perimeter, in the lamp `#ff8300`. Icons take `currentColor`, so they inherit a contrast that already passes for text.

## Icons

NN/g, Icon Usability: outside a few universal marks, an icon without a visible label is ambiguous, and the label has to be showing, not hidden until hover. Play is kept as a word for that reason. The mark is a second cue, not a replacement.

Apple’s SF Symbols: the symbol’s point size is the text’s point size, the weight matches, and the outline variant belongs next to text. The fill variant is the selected state. These marks are drawn for a 16 px em, which is the 14 px control plus the leading around the cap height. One stroke, 1.75 px, round caps. Play is a triangle and Pause is two bars, both filled, because a filled playback mark is the familiar one and a 1.75 px outline triangle would fall into the thin-stroke problem. Reset is a counterclockwise arrow. Code is a pair of brackets. Hide is a chevron pointing back into the column. The menu chevron and the built-ins chevron use the same stroke and the text color. Every mark is `aria-hidden`; the button’s word remains the name.

## Motion

Material’s animated-icon guidance: a simple transition fades or scales, and a simple icon is about 100 ms. A shape change such as play and pause is the middle group, about 200 ms. The active transport icon scales from 0.84 to 1 in 160 ms with a fast-out curve. The built-ins chevron rotates in 200 ms. Nothing loops. `prefers-reduced-motion: reduce` removes both, and the state is still visible without the travel. MDN documents that query as the way to honor the system setting; WCAG’s animation-from-interaction guidance is why the motion is not required in order to see the state.

Sources: Apple Human Interface Guidelines, Typography and SF Symbols; Nielsen Norman Group, “Icon Usability” and “Top 10 Application-Design Mistakes”; Material Design 3, color roles and tonal palettes; Material Design, Animated icons; W3C, Understanding 1.4.3, 1.4.11, and 2.4.13; MDN, `prefers-reduced-motion`.
