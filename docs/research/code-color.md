# Code color

The page stays black, white, and gray. The draw code is the place a hue is allowed, because a token’s job has to be readable as color. The chrome, the sheet, and an unpainted stroke do not take these hues. The contrast arithmetic is the WCAG 2.2 formula already used in `docs/plan/plan.md`.

Each figure is the contrast of that hex on the editor ground `#000000`, then on the active line `#161616`. Text has to clear 4.5:1 on both. The wave is a mark, not a letter, and it clears 3:1.

| Role | Hex | On `#000000` | On `#161616` |
| --- | --- | --- | --- |
| Names, operators, the tip | `#e8e8e8` | 17.14 | 14.77 |
| Comments | `#9a9a9a` | 7.46 | 6.43 |
| Language words (`fn`, `let`, `True`, `False`) | `#9dc1ff` | 11.51 | 9.91 |
| Shape and type names (`Point`, `Path`, `Paint`) | `#f0c48a` | 12.97 | 11.17 |
| Numbers and strings | `#d4c2f5` | 12.83 | 11.06 |
| The fault wave | `#ffffff` | 21.00 | 18.10 |

Language words, shape names, and literals are the three hues. Names the person wrote, and the operators between them, stay the ink, so the column does not color every character. Comments stay the quiet gray, in italic.

The wave is white, the same white as the error chip’s border. It is drawn in the padding under the glyphs, on the black ground, so it remains a separate mark when the token itself is light. The sentence under the line is the diagnostic the app already produces, in `#e8e8e8`.
