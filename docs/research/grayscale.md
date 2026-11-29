# Black, white, and gray

The page asked for a palette with no hue. The field is black, the band is a gray, the letters are a light gray, and white is the one step that means “on.”

White is the accent because a grayscale scheme has no second hue to spend. It fills Pause while the drawing runs, the side of a slider up to the thumb, the current drawing, and the focus ring. Hover turns an outlined control’s stroke and its words white. Text on a white fill is black. `#e8e8e8` on white is 1.23:1, so it is not used there.

An unpainted stroke is `#ffffff` on `#000000`. `Paint` still carries its own red, green, and blue. The clear color is the same black as the page, including the WebGL clear.

| Role | Hex | Contrast that has to hold |
| --- | --- | --- |
| Field, editor, clear | `#000000` | |
| Panel | `#242424` | 1.35 against the field, enough for a full-width band |
| Button | `#2e2e2e` | |
| Hover fill | `#3a3a3a` | |
| Active line, error chip | `#161616` | |
| Text and control borders | `#e8e8e8` | 17.14 on black, 12.67 on the panel, 11.08 on a button, 9.28 on hover |
| Quiet sentences, comments | `#9a9a9a` | 7.46 on black, 5.52 on the panel, 4.83 on a button |
| Reference rules | `#6e6e6e` | 3.04 on the panel |
| White accent | `#ffffff` | 21 on black, 18.42 on the panel, 11.37 on hover |
| Filled hover / press | `#e0e0e0` / `#cfcfcf` | Black text is 15.91 and 13.48 |

The error border is white. A red border would be a hue. The draw code’s tokens are the exception to the gray page, and the wave under a fault stays white. Both are in `docs/research/code-color.md`.

Sources: the WCAG 2.2 contrast formula, the same one used in `docs/plan/plan.md`. Material’s primary role is the reason white, not the body text, is the filled state.
