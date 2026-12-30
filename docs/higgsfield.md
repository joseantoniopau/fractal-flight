# Making art for Fractal Flight with Higgsfield

The game accepts three kinds of file today, in **More**, under *Your own pictures and film*.

## Moving skies: Seedance 2.6

Mode `omni_reference`, 1080p, 16:9, 10 seconds, audio off. Use the **same picture as `start_image` and `end_image`** so the film loops without a jump. The game mirrors it around the horizon, so there is no seam.

- *Slow time-lapse of towering cumulus clouds at golden hour, seen from inside the sky. Locked camera, no ground, no horizon line, no birds, no text. Soft volumetric light, gentle drift from left to right.*
- *Aurora curtains folding slowly over a star field, deep green and violet. Locked camera, no ground. Fine filaments, true blacks, no text.*
- *A living nebula turning slowly, magenta and gold gas lit from within by young stars. Locked camera, no planets, no text.*
- *Dark storm ceiling lit from inside by distant lightning, cold blue-grey. Locked camera, no ground, no rain on the lens.*

## Surface textures: any still-image model

Square, 2K.

- *Seamless tileable texture, flat even light with no shadows, straight-on view: weathered black basalt inlaid with worn gold asanoha lines.*
- *Seamless tileable texture, flat even light: ancient carved ivory with fine cracks and dust in the grooves.*
- *Seamless tileable texture, flat even light: wet iridescent beetle shell, tight macro detail.*

## Still skies

A 2:1 equirectangular panorama. Ask for *"360 degree equirectangular panorama, left and right edges match"*. It also becomes the light source for the world.

## Not supported yet

- **A 3D flyer.** Image-to-3D models can make a rigged, textured GLB, but the game draws its flyer with mathematics and has no mesh renderer. That would need building first.
- **Sampled sound effects.** All sound is synthesised live.
