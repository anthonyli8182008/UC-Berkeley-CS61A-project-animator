# Decisions the final plan closes

Retrieved 26 November 2026. This note records the measurements and the arithmetic behind `docs/plan/plan.md`. It does not describe how to build the renderer. No assignment page and no copy of the hosted animator were opened.

The earlier immersive notes left five things undecided: the sRGB yellow, the strength of the cast on the animation column, the frame cost of bloom, whether to import three.js, and what Gradescope’s remote tests click. The last of those stays undecided, because the tests are not in this repository. The other four are closed here.

## The lamp color is a measured chromaticity, clipped to sRGB

### Takeaway

Low-pressure sodium light, the kind named for Eliasson’s hall, has CIE chromaticity x = 0.569, y = 0.421. That point is outside the sRGB gamut. The brightest displayable color on the same line from D65 white is the deep amber `#ff8300`, not a lemon yellow. Darker stage colors are that same linear RGB scaled down. Text on those darks is an off-white that clears WCAG 4.5:1 by a wide margin.

### Cited findings

- Boynton’s table of common lamps lists low-pressure sodium at CIE x = 0.569, y = 0.421, correlated color temperature 1740 K. The same chapter says the lamp is the paired sodium lines at 589.0 and 589.6 nm and is monochromatic for practical purposes, so surfaces under it differ in the amount of that light and not in hue. — [Robert M. Boynton, “Color Science,” *Encyclopedia of Physical Science and Technology*, 2003, via ScienceDirect](https://www.sciencedirect.com/topics/mathematics/fluorescent-light)
- Lamptech describes the same discharge as “deep yellow wavelengths at 589.0 and 589.6 nm” with no color rendering. — [The Low Pressure Sodium Lamp, spectral properties](https://www.lamptech.co.uk/Documents/SO%20Spectral.htm)
- Eliasson’s studio lists the materials of *The weather project* as “Monofrequency lights, projection foil, haze machines, mirror foil, aluminium, scaffolding,” and says the semicircle was “backlit by approximately 200 mono-frequency lights.” — [Studio Olafur Eliasson, *The weather project*, 2003](https://olafureliasson.net/artwork/the-weather-project-2003/)
- Tate’s press release says the hall was “illuminated with mono-frequency lamps” and “transformed into a monochrome landscape,” and that the machinery was left where a visitor can see it. — [Tate, 16 October 2003](https://www.tate.org.uk/press/press-releases/unilever-series-olafur-eliasson-weather-project)
- WCAG 2.2 defines relative luminance for sRGB and the contrast ratio (L1 + 0.05) / (L2 + 0.05). Ordinary text needs 4.5:1. The understanding document says a computed 4.499:1 does not pass. — [Understanding 1.4.3](https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum)
- The linear-sRGB-from-XYZ matrix used below is the CSS Color 4 matrix (D65). A check against XYZ (0.95047, 1, 1.08883) returns linear RGB within 0.0003 of (1, 1, 1).

### Arithmetic

D65 white chromaticity is taken as x = 0.31272, y = 0.32903. Points on the segment from that white to Boynton’s sodium (0.569, 0.421) share sodium’s dominant wavelength. For each point, Y was raised until one linear-sRGB channel hit 1. Past about 88 percent of the way from white to sodium, the blue channel hits 0 before any channel can be pushed higher, which is the gamut wall.

The last in-gamut point on that segment:

- chromaticity about x = 0.539, y = 0.410
- CIE Y about 0.376
- linear sRGB (1, 0.22853, 0), blue lost in the rounding
- encoded sRGB `#ff8300`
- WCAG relative luminance 0.375

`#ff8300` is a deep amber. A lemon hex would be a different dominant wavelength than the lamp Tate and the studio describe. Channel-clipping the raw out-of-gamut sodium vector (linear RGB about (2.83, 0.57, −0.10) at Y = 1) and scaling the red channel to 1 lands on the same edge, near `#ff7c00`. The ray from white is the one used, because it keeps the dominant wavelength. The two clips agree that the displayable lamp is amber, not `#ffe600`.

Dark surfaces use the same linear RGB multiplied by a constant, which is Boynton’s “amount of light, not hue”:

| Role | Scale on the lamp’s linear RGB | Hex | WCAG L |
| --- | --- | --- | --- |
| Canvas field | 0.018 | `#240d00` | 0.0066 |
| Animation column | 0.042 | `#3a1900` | 0.0159 |
| Control panel | 0.058 | `#441e00` | 0.0216 |
| Button fill | 0.078 | `#4f2400` | 0.0292 |
| Button hover | 0.100 | `#592a00` | 0.0378 |

The editor is not on this ray. It is the neutral `#121214` (L = 0.0061), the scaffolding outside the monochrome hall.

Contrast of `#f3efe6` (L = 0.865), the text color:

| Against | Ratio |
| --- | --- |
| `#3a1900` column | 13.87 |
| `#441e00` panel | 12.78 |
| `#4f2400` button | 11.55 |
| `#121214` editor | 16.31 |

`#bab09e` against the panel is 6.84. `#ff8300` against the field is 7.50, which is the brightness the bloom mask needs: the stroke is the bright object and the field is not. `#ff8300` against `#bab09e` is only 1.15, so a focus ring cannot be “the border turns from gray to amber.” A 2 px outline that replaces panel pixels with `#f3efe6` changes those pixels by 12.78:1.

The error border `#e25c4a` against the column is 4.45. That is above the 3:1 non-text requirement and below 4.5:1, so it is a border, and the error’s words are `#f3efe6` on `#2a1814` at 14.77:1.

### Inference

The cast on the animation column is not a mix percentage taken from a photograph of the Turbine Hall. No such percentage was published. The cast is the lamp’s own linear color at scale 0.042, one step above the canvas field at 0.018 and one step below the control panel at 0.058. The steps are small on purpose: the column, the panel, and the field are one dark room, and the stroke at full scale is the light in it.

## The camera frames the 1000-unit box from the isometric direction

### Takeaway

The projection is a perspective camera with a 50° vertical field of view, the three.js default. The opening position looks at the origin from the isometric direction, far enough that the box’s bounding sphere subtends 40° inside that 50° field. Near, far, and dolly limits follow from that sphere so the sheet is neither clipped nor entered.

### Cited findings

- three.js `PerspectiveCamera` defaults are vertical fov 50, aspect 1, near 0.1, far 2000. The docs describe this projection as mimicking the way the human eye sees. — [PerspectiveCamera](https://threejs.org/docs/pages/PerspectiveCamera.html)
- An isometric view direction is a rotation of 45° about the vertical axis and then arctan(1/√2) ≈ 35.264° about the horizontal, which is the direction along the cube diagonal. Isometric projection itself is parallel, not perspective. — [Isometric projection, Wikipedia](https://en.wikipedia.org/wiki/Isometric_projection), retrieved 26 November 2026
- Depth-buffer resolution worsens as the near plane moves toward the eye. Moving the far plane in barely helps once far is much larger than near. Coincident surfaces z-fight; the cures are to separate them, raise near, or avoid asking the depth test to order them. — [NVIDIA, “Visualizing Depth Precision”](https://developer.nvidia.com/blog/visualizing-depth-precision/); the near-versus-far dependence is the standard derivative of the perspective depth map, restated in [The precision a depth buffer has left](https://www.visualplane.xyz/essays/the-precision-a-depth-buffer-has-left/)
- `src/shape.gleam` maps a 1000-wide box centered on the origin. `src/canvas.mjs` places the origin at the center of the bitmap and runs positive y toward the bottom.

### Arithmetic

The square from −500 to 500 in x and y, at z = 0, has bounding-sphere radius R = 500√2 ≈ 707.11. A vertical field of 50° has a half-angle of 25°. The opening view gives that sphere an angular radius of 20°, one fifth of the field left as dark margin:

d = R / sin(20°) ≈ 2067.44

The isometric direction from the origin is the unit vector (1, 1, 1)/√3, so the camera position is (d, d, d)/√3 ≈ (1193.64, 1193.64, 1193.64), target at the origin, up (0, 1, 0).

At that distance the nearest point of the sphere is d − R ≈ 1360. The dolly-in limit used by the plan is 900, which still leaves 900 − R ≈ 193 units between the camera and the sphere. A near plane of 50 sits inside that gap. A dolly-out limit of 6000 needs a far plane beyond 6000 + R; 12000 does. three.js’s own near of 0.1 is not used: on a scene 1000 units wide it spends the depth map on empty space in front of the sheet. The strokes are coplanar, so the plan does not ask the depth test to order them anyway. The near plane is set for clipping, not for sorting the ink.

## Bloom cost is a removal rule, not a millisecond claim

### Takeaway

No source found in the earlier VFX note, and none found for this note, gives a millisecond cost for Kawase bloom plus a few thousand ribbons on a current integrated GPU. The plan therefore does not state one. It states which pass is dropped when the running machine misses frames, and it caps the buffer the blur has to read.

### Cited findings

- Oat’s account of Kawase’s glare: downsample to 1/16, then a repeated 4-tap blur; more iterations, a wider blur. — already quoted in `docs/research/immersive-3d/line-art-vfx.md` from [Chris Oat, “Real-Time 3D Scene Post-processing”](https://www.chrisoat.com/papers/Oat-ScenePostprocessing.pdf)
- James and O’Rorke: glow is low-frequency, so render it at a quarter or a third of the resolution. They publish operation counts, not a bloom-pass time. — [GPU Gems, chapter 21](https://developer.nvidia.com/gpugems/gpugems/part-iv-image-processing/chapter-21-real-time-glow)
- The three.js manual’s responsive-design page, in the section on capping a drawing buffer, uses `3840 * 2160` as the example maximum pixel count. — [three.js manual, Responsive Design](https://threejs.org/manual/pages/responsive.html)
- Rougier’s 19.667 ms figure remains a 2013 GeForce GT 650M measurement at 10,000 one-pixel segments, as already cited. It is not reused here as a 2026 budget.

### Inference

The blur runs on a 1/16-scale copy of a buffer that is already capped at two device pixels per CSS pixel and at 3840×2160 pixels. That is the cost bound the sources support. If the wall-clock gap between animation frames exceeds one and a half times a 60 Hz interval, three times in a row, the bloom pass is the one that stops. That threshold is “a missed refresh,” not a measured GPU time.

## The renderer is the one file that already owns the clock

### Takeaway

three.js is not a dependency of this design. `gleam.toml` has no JavaScript bundler and no `three` package. The orbit map, the 50° camera, and the line expansion are specified from their sources so the page can follow them without importing the library. The measured 190 kB cost cited earlier is a reason the library stays out, once the behaviors it would have supplied are written down.

### Cited findings

- `gleam.toml` in this repository lists Gleam packages only. `index.html` loads the compiled Gleam module and `animator.css`. There is no npm manifest.
- OrbitControls defaults retrieved with the earlier 3D note, and confirmed against the three-stdlib source on 26 November 2026: left button rotates, middle dollies, right pans, one finger rotates, two fingers dolly and pan, `enableDamping` false, `dampingFactor` 0.05, `autoRotate` false, `rotateSpeed` 1, `zoomSpeed` 1, `panSpeed` 1, `keyPanSpeed` 7, `screenSpacePanning` true, arrow keys, `listenToKeyEvents` attaches to an element the caller chooses, `saveState` / `reset` restore a stored camera. The docs describe damping as inertia that gives the controls a sense of weight. — [OrbitControls](https://threejs.org/docs/pages/OrbitControls.html)
- Bundle size of three@0.187.0, 190 kB minified and gzipped, remains the figure in `docs/research/immersive-3d/interactive-3d-canvas.md`.

### Inference

Importing three.js would add a package the Gleam build does not fetch, to obtain a line primitive and a camera controller whose contracts are already public. The plan adopts those contracts and leaves the package out. `autoRotate` stays off. Damping is turned on at the published factor 0.05, and turned off under `prefers-reduced-motion`, because the factor is the library’s own definition of weight and the reduced-motion preference is the published reason to drop interaction inertia.

## What is still not in any local file

Gradescope’s scoring tests for the canvas, the editor, and the three controls are not in this repository. `test/animator_test.gleam` says so. This note does not infer what those tests click. The plan’s contract is the one the local source actually enforces: the five selectors on the first view, and the playback behavior `src/app.gleam` and `src/canvas.mjs` implement.
