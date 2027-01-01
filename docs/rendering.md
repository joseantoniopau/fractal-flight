# How it is drawn

One WebGL 2 page, no engine and no downloaded models. Every solid is a signed distance field traced on the graphics card. This lists what is really in the code, what is an approximation, and what is not there.

## In the game

| Area | Technique | Where you see it |
|---|---|---|
| Geometry | Signed distance fields, sphere tracing, smooth unions, repeated folding, triply periodic minimal surfaces (gyroid, Schwarz P), {7,3} hyperbolic tiling, Apollonian-style foam, heightfield terrain with erosion | Every world |
| Endless dives | Up to twelve scales of one repeating cell, each stored relative to the camera in double precision, so depth has no limit | Flying into any shape or wall |
| Entering and changing | One scene, one pass. The structure is cut into the world's own distance field, and the world grows about your eye, which changes nothing you can see except size. Surfaces recede or return by moving the level of the field. The picture's memory is carried through every change and the new image is fed into it slowly | Every entry and every change of world |
| Level of detail | Structure finer than a few pixels fades out; scales that cannot matter are skipped; low-resolution depth pre-pass to jump empty space | Everywhere |
| Color | Palettes built in Oklab. Dives use a formal harmony (complement, split complement, triad, near-analogous) in 60/30/10 shares. Light and shade are opposites in temperature | Every world and dive |
| Materials | GGX highlights, Fresnel (Schlick), metals and dielectrics, thin film, clear coat, brushed grain, translucency with Beer-Lambert absorption, three-band dispersion | Per world: marble, bronze, glass, wax, pearl, wood, crystal |
| Light | HDR throughout, prefiltered environment light, one ray-traced bounce, traced soft shadows, ambient occlusion with colored bounce, screen-space reflections, caustics under water | Every world |
| Air | Ray-marched haze with shadowed sun shafts and a shadowed nearest lamp, Henyey-Greenstein scattering, volumetric clouds | Every world except open space |
| Camera | 36 x 24 mm sensor, 17 to 135 mm lenses, thin-lens blur circle, round aperture, focus tracking, critically damped lens and focus moves, framing held by moving the camera | **More > Lens** |
| Image | Temporal anti-aliasing with history clamping, motion vectors and motion blur, multi-scale bloom, ACES tone curve with hue-preserving roll-off, dithering | Everywhere |
| Speed | Resolution and quality follow the measured GPU time | Automatic, or **More > Detail** |

85 mm gives 23.91 x 16.07 degrees on a 3:2 window. A window of another shape is always filled, never letterboxed.

## Approximations

- Light bounces once, then a formula stands in for the rest.
- Translucency estimates thickness from four samples. It is not a full scattering simulation.
- Dispersion bends red, green and blue separately. It is not spectral rendering.
- Depth of field in flight is a filter that uses the real blur-circle formula. In **Photo** it is true, built from many positions across the aperture.
- One unit of the world is taken as four metres so that apertures mean something.

## Not in the game

Orthographic projection, WebGPU and compute shaders, path tracing during flight, polygon meshes, tessellation, NURBS, and full fluid, soft-body or rigid-body simulation. The water is a surface wave simulation. Frame rate has not been measured on every Mac.
