# Motion and the drawing menu

The durations already chosen for icons stay. A column, a menu, and the built-ins list are larger than an icon, so they take a little longer, and they still stop when the system asks for less motion.

## What eases

Material’s icon guidance puts a simple state change near 100 ms and a shape change near 200 ms. A panel is the next step up: long enough to see the edge travel, short enough that the tool is there when the hand arrives. The code column’s width eases over 360 ms on `cubic-bezier(0.22, 1, 0.36, 1)`, which starts quickly and settles, in both directions. The closed rule changes `width` only. `max-width` stays 480 px. A closed `max-width: 0` is not in that transition, so it clamps the used width to nothing on the first frame and the close snaps, while the open still eases because its max-width is already wider than the traveling width. The editor node stays mounted at width 0. `display: none` cannot ease, because the box leaves the layout in one step.

The built-ins list is a `details` element. Its content box eases from `height: 0` to `min(320px, 42vh)` over the same 360 ms, and back. That end height is a length, so the edge the eye follows is the whole animation. `height: auto` is the full list, which is taller than the column, and the flex layout clips it: the visible edge then finishes in the first part of the curve and the rest of the motion is hidden. The list scrolls inside the open height, and the editor keeps the space above it. `content-visibility` uses `allow-discrete` so the list stays painted until the close finishes. The chevron still turns in 200 ms. The summary stays put; the list is what grows and shrinks.

Play and Pause are one button. The icon and the word occupy the same grid cell and crossfade over 200 ms, so the button does not grow when the longer word appears. While the drawing is running the button reads Pause and uses the filled capsule. While it is paused the button reads Play and is outlined. Pause still calls `set_speed(0)` and does not move the speed slider. Play still resumes at the slider’s speed.

Hover is the same 160 ms color change, and only inside `@media (hover: hover)`, so a tap does not leave the hover fill stuck. An outlined control’s stroke and its words turn `#ff8300`, which is 4.84:1 on the hover fill.

`prefers-reduced-motion: reduce` sets `transition: none` and `animation: none` on these elements. The column still opens, the button still changes word, and the menu still opens. The travel is what goes.

## The menu

The closed select can be painted. The open list, in Chrome, is the platform popup. `appearance: none` does not restyle that popup, and the customizable select element is not baseline. The visible menu is therefore a list in the page, in the panel color, with a 16 px radius, opening upward so it stays on screen. The native `<select data-test-id="drawing-select">` stays in the document, visually hidden, and still receives the same selection, including an empty value for “New drawing…”.

Sources: Material Design, Animated icons; MDN, `prefers-reduced-motion` and `appearance`; the contrast figures in `docs/plan/plan.md`.
