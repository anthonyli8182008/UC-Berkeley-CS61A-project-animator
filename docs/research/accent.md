# The accent

The chrome had two roles and no accent. Surfaces are scales of the lamp, and the letters are a warm neutral of the same hue. `#feece6` was doing the work of an accent, but it is a lightness of that neutral, so a filled button and a slider read as off-white on brown. Material’s color roles separate surface (the large quiet areas) from primary (the fill, text, and icon that mark the important action and the active state). The eye goes to a saturated color first, so the accent stays on those states and does not repaint the room.

The accent is the lamp, `#ff8300`. A second hue, a cool one in particular, would be a color this lamp does not show: the plan’s room is that one light at different amounts. The field stays `#240d00`. It is the clear color of the sheet, and changing it would move the picture.

## Where it sits

Primary is the playing transport, the filled side of a slider, the current drawing, the focus ring, and the hover of an outlined control. Ordinary labels, Reset, Code, and Hide stay the neutral. Keywords stay `#aea29e`. An orange program beside an orange drawing would spend the accent twice.

`#aea29e` on `#ff8300` is 1.00:1. Text on the accent is `#240d00`, which is 7.50:1. The same pairing is the current drawing’s row.

Hover of the filled control lightens the lamp to `#ff9961`. Dark text on it is 8.81:1. Press darkens it to `#d36b00`. Dark text on that is 5.19:1.

## The slider

`#ff8300` on the old track `#837976` is 1.71:1. No track lightness is 3:1 against both the panel (`#441e00`, luminance 0.0216) and the lamp (luminance 0.375): the track would have to be at least 0.165 to clear the panel and at most 0.092 to clear the lamp. The empty side is therefore the field `#240d00`, inside a 1 px `#aea29e` stroke. That stroke is 5.90:1 on the panel, which is what identifies the control. The lamp on the field is 7.50:1, which is the filled side.

The thumb stays `#feece6`. Paper on the lamp is only 2.16:1, so the thumb carries a 2 px `#240d00` ring. The ring on the lamp is 7.50:1, and the paper on the empty side is far above 3:1.

The focus ring is `#ff8300`, 2 px, offset 2 px. On the field it is 7.50:1. On the panel it is 5.94:1. It is absent until focus moves.

Sources: Material Design 3, Color roles (primary against surface); the luminance figures already in `docs/plan/plan.md`. Contrast here uses the same WCAG 2.2 formula.
