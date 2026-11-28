# Depth cueing a wireframe

Read on 27 November 2026. The question is how a stroke should get quieter as it gets farther from the camera, without blurring it and without hiding the lines behind it.

## What the sources say

Depth cueing is the older name for lowering a mark's intensity with distance from the eye. The SIGGRAPH '99 advanced OpenGL notes describe it as a linear interpolation between the object's color and zero, and say the usual implementation is the fog stage with a linear function and the fog color set to black (or, in the depth-cue sample, to the clear color). The slide that goes with those notes states the same idea in one line: vary intensity with depth, and attenuate the color of objects distant from the eye.

OpenGL's linear fog is the formula those notes point at. `glFog` defines it as

`f = (end − z) / (end − start)`

with `f` clamped to `[0, 1]`, and the fragment color replaced by `f * color + (1 − f) * fogColor`. `z` is the distance in eye coordinates from the eye to the fragment. At `z = start`, `f` is 1 and the fragment keeps its color. At `z = end`, `f` is 0 and the fragment is the fog color. The man page also says fog does not change alpha. On a clear color of black, mixing toward black is the same picture as drawing the stroke more transparently. This room's clear color is `#240d00`, so the same mix is toward that ground.

The depth-cue sample sets `GL_FOG_START` and `GL_FOG_END` to the near and far planes of a projection that tightly brackets the object. This camera's near plane is 50 and its far plane is 12000, and a drawing lives in the 1000-unit box at a distance of about 1036. Spread across 50 to 12000, the front and the back of that box differ by only a few hundredths of `f`, which would not read. The sample's lesson is the bracket, not those two numbers: start at the near end of the thing being cued, end at the far end.

Exponential fog needs a density. Nothing published here measures a density for this box, so that form is not used.

Depth of field is a different effect. It blurs by distance. The picture plan already leaves it out, because the sheet has no surfaces to focus and the stroke is the mark. Cueing changes coverage, not sharpness.

## Decision

Wireframe strokes use the linear cue. `start` is the nearest vertex of the open drawing and `end` is the farthest, both measured along the view from the camera toward the target, so a stroke that crosses the field at one depth stays even. The nearest fragment keeps its own color and its halo. The farthest is drawn in the room's color, so against the ground it disappears, and its halo goes with it. The two ends are the whole drawing, including edges the pen has not reached, so the cue does not slide as the clock advances. Turning or dollying changes them, because the view changed.

The cue changes the color and leaves the coverage alone. That is what `glFog` specifies: fog does not affect alpha. It is also what a dense wireframe needs. The car is thousands of edges on the same pixels. Scaling coverage by `f` was tried on the running page, and the far side stayed solid, because faint edges piled up until the pixel was covered again. An opaque stroke whose color has already moved toward the room does not pile up. A nearer stroke, drawn later, replaces it.

A drawing whose nearest and farthest vertices lie within one world unit has no depth to cue. One unit is the integer grid of the language. Those strokes stay at full color.

Lines stay out of the cue. They are the sheet, and a sheet of lines is unchanged. The 2D fallback has no camera, so it does not cue either. Under `prefers-reduced-transparency` the cue is off: that preference already keeps the solid stroke and drops the translucent halo, and this cue is the same kind of depth treatment the preference is asked to quiet. The strokes stay at full color.

Where two wire strokes cross, the farther one is drawn first. OpenGL could let the depth test keep the near fragment. This sheet leaves the depth test off, because the ribbons are coplanar and a depth test on them z-fights. Drawing far to near is what makes the nearer stroke the one that covers the crossing.

## Sources

- Segal, M. and Akeley, K. "The OpenGL Graphics System: A Specification, Version 2.1", section 3.10, Fog. `f = (end − z) / (end − start)`, clamped, then `C' = f C + (1 − f) C_fog`.
- `glFog` manual page. The same three modes, and the note that fog does not affect alpha. https://www.dei.isep.ipp.pt/~matos/cg/docs/manual/glFog.3G.html
- SIGGRAPH '99 Advanced OpenGL course notes, section 15.4, Depth Cuing. https://www.opengl.org/archives/resources/code/samples/sig99/advanced99/notes/node278.html
- The same course, "Depth Cuing" slide: vary intensity with depth. https://www.opengl.org/archives/resources/code/samples/sig99/advanced99/course_slides/cad2/tsld049.htm
- Microsoft, "Porting Depth Cueing and Fog Commands," the `depthcue.c` sample: linear fog, per pixel, fog color equal to the clear color, start and end on the planes that bracket the wireframe. https://learn.microsoft.com/en-us/windows/win32/opengl/porting-depth-cueing-and-fog-commands
