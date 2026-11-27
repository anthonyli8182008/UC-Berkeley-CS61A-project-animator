# A 3D shape is a stroke, not a shaded body

Read on 27 November 2026, and revised the same day. The sheet, the clock, and the coordinate rule are the ones already in the repository.

## What should a Sphere, a Box, and a Triangle look like?

### Takeaway

Draw the edges, and do not fill a face. Each edge is the sheet's existing stroke: the path's thickness, the fringe, and the halo. An unpainted edge is the lamp color. `Paint` can give an edge its own color and its own glow; that does not fill a face. Over the path's start and end, the pen walks those edges in order, from one vertex to the next, the way a line walks from its start point to its end point. The shape does not scale up from its center.

### What was set aside

A filled body, shaded with half-Lambert, was the first version of these shapes. Half-Lambert is the Valve form: scale the cosine by 1/2, bias by 1/2, and square (Mitchell, McTaggart, and Green, "Shading in Valve's Source Engine," SIGGRAPH 2006). That shade hides the vertices and the paths, and the reveal scaled the whole body. Both disagree with the picture these shapes are for. The formula is not used. There is no second light and no ambient term, because there is no surface to shade.

The strokes share the sheet's ink target. A filled body was kept out of that target so its mask would not light the field. An edge is the same kind of mark as a line, so it belongs in the target, and a drawing with no edges does not run the pass.
