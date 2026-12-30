# Fractal Flight

A psychedelic flight through breathing fractal worlds, in one HTML file. Every world is generated from a short code, no two launches are the same, and nothing is solid: you can fly into anything.

## Play

Open `index.html` in Chrome on a computer. Chrome is best because it can also listen to the sound your Mac is playing.

| Do this | With |
|---|---|
| Steer | Drag, or arrow keys |
| Boost | Hold Space |
| Shrink into an object and find the world inside it | Hold Z, or spread two fingers |
| Grow until your world becomes an object in a larger one | Hold X, or pinch |
| New world / go back | N / B |
| Photo mode | P |
| Hide everything | H |

If it runs slowly, open **More** and set Detail to Save battery.

## What is inside

- **12 kinds of world:** temples, caverns, crystals, foam, reefs, living flesh, light cathedrals, gothic crypts, galaxies, fractal forests, open skies and mountains.
- **Ray tracing:** worlds are traced on your graphics card, with soft shadows, bounce light, reflections and lamps that cast shadows.
- **Air:** volumetric clouds, mist, smoke, god rays and nebulae.
- **Surfaces:** carved relief from 15 known geometries (asanoha, honeycomb, sunflower, golden spiral and more), PBR textures, sky-captured lighting and filmic color grades.
- **Terrain:** heightmaps worn down by simulated rain.
- **Speed control:** the game watches its own frame rate and trades detail to stay above 50 frames a second.

## Music

Each world composes its own music from its geometry. You can also choose Ambient, Minimal, House or Dark techno, and the style decides which worlds appear, what time of day it is there and how it is filmed.

To grow worlds from **Spotify** or **rekordbox**, start your music, press the button in **More**, choose your screen in Chrome's box and switch on its sound. With a DJ controller, also tick PC MASTER OUT in rekordbox's audio settings. If the music stops, a built-in style takes over.

Sound is analysed on your own computer. It is never recorded or sent anywhere.

## Your own pictures and film

In **More**, add a tileable surface texture, a sky panorama, or a video that plays across the whole sky and lights the world. See [docs/higgsfield.md](docs/higgsfield.md) for prompts.

## How the music works

[docs/geometry-music-engine-report.md](docs/geometry-music-engine-report.md)
