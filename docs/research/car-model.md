# A public-domain car for the drawing language

Read on 27 November 2026. The sheet still strokes edges and does not fill a face, so a car in this program is a mesh of `Triangle` values, not a shaded body. The interpreter stops an evaluation at 250,000 steps (`src/limits_ffi.mjs`). A triangle written as `Path(Paint(Triangle(Point3, Point3, Point3), ...), ...)` costs about 34 of those steps, so a drawing can hold a few thousand triangles and not a hundred thousand.

## What was set aside

The Khronos glTF sample **Toy Car** is public domain. Its README in `KhronosGroup/glTF-Sample-Assets` (`Models/ToyCar/README.md`, read the same day) says Creative Commons Zero v1.0 Universal, Guido Odendahl for the model and Eric Chadwick for the materials and the scene. It is a toy on a cloth, with a number on the roof. It is not a road car.

Kenney's Car Kit (OpenGameArt, CC0) is a set of low-poly game vehicles. The forms are blocks. They are not a realistic car.

Models of named production cars were left out. A manufacturer’s body is not something this search treated as free just because a file was posted.

## The mesh that was used

**Family Sedan**, a generic four-door car with no badge, published at `https://tevy.dev/models/family-sedan` (version v1, 8 November 2026). Three places say the same thing about the rights:

- The model page says the license is CC0 1.0.
- The site’s front page says every asset is CC0 1.0 and free for any use.
- The downloaded file `family-sedan/v1/lod2.glb` has `asset.copyright` set to `CC0 1.0, https://tevy.dev`, and `asset.generator` set to `tevy.dev`.

CC0 is a waiver. The drawing may include a converted copy of this mesh. No attribution is required by that waiver. The example still names the source in a comment, so the mesh can be found again.

The file is 4.91 m on its longest side, which matches the page. glTF Y is up and the nose is +Z. Program `y` is that Y negated, so the wheels sit below the roof. The model is centered on the origin and scaled so the longest side is 700 of the sheet’s units. Integer rounding drops the triangles that collapse, which leaves 5,430.

The page also offers a 149,996-triangle mesh and a 60,300-triangle mesh. Either one, written triangle by triangle, runs past the step limit. The example uses the 5,632-triangle mesh (LOD2). It is the detailed mesh’s own low-detail form, not a second model.

The file stores its vertices with `EXT_meshopt_compression` and `KHR_mesh_quantization`. Decoding those and applying each node’s transform is what produces the coordinates. The wheels are separate nodes, including the mirrored pair, so each wheel is transformed on its own.

Paint keeps the body color’s hue and is lightened until a stroke of it shows on the dark sheet. The metallic factor in the file is nearly black, which would disappear into the ground. Glass, lamps, tires, and trim keep their own colors. The shape slider adds to the paint’s red, green, and blue, up to 100, and those sums stay inside 0 to 255. The nose is time 0 and the tail is time 32, and each triangle’s stroke runs for eight tenths, so the last of them ends at 40.
