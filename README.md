# Fractal Flight

A psychedelic flight through breathing fractal worlds, that grow from the music your computer is playing. Every world is generated from a short code, no two launches are the same, and nothing is solid: you can fly into anything.

## Install on a Mac

Paste this into Terminal:

```bash
curl -fsSL https://raw.githubusercontent.com/joseantoniopau/fractal-flight/main/install.sh | bash
```

It puts **Fractal Flight** in Applications, adds an icon to your desktop and starts it. (Add `-s -- --no-icon` after `bash` to skip the icon.) Run the same line again to update.

- **To build it yourself,** clone this repo and run `./install.sh --build`. That needs Apple's command line tools (`xcode-select --install`) and nothing else.
- **Needs** macOS 13 or later, and 14.2 or later to hear your music directly.
- **The first time,** your Mac asks to let the game hear system audio. Choose Allow. The app is not signed with a paid Apple certificate, so your Mac may ask again after an update.
- **To remove it,** drag it from Applications to the Bin, along with the icon on your desktop.

The app has its own window and draws on your graphics card. Inside it uses Electron, the same engine as the Spotify and Discord apps, so no browser needs to be open.

## Play

| Do this | With |
|---|---|
| Steer | Drag, or arrow keys |
| Boost | Hold Space |
| Shrink into an object and find the world inside it | Hold Z, or spread two fingers |
| Grow until your world becomes an object in a larger one | Hold X, or pinch |
| New world / go back | N / B |
| Go straight to a rare place | 2 pillars of faces, 3 floating faces, 4 the world of eyes, 5 redwoods, 6 wildflowers, 7 electric whales, 8 the neural world |
| Breakthrough | Hold boost for about 15 seconds, or keep shrinking (or growing) three worlds in a row |
| The full five-stage journey | J |
| Full screen | Control Command F |
| Photo mode | P |
| Hide everything | H |

If it runs slowly, open **More** and set Detail to Save battery.

## What is inside

- **13 kinds of world:** temples, caverns, crystals, foam, reefs, living flesh, light cathedrals, gothic crypts, galaxies, fractal forests, open skies, mountains and hyperbolic chambers.
- **Rare finds:** an endless colonnade of living faces, a vigil of realistic eyes that each blink and look around for themselves, redwoods (now and then in copper, ice or living light), fields of wildflowers and pods of electric whales.
- **Living foliage:** grass, flowers and falling leaves are separate pieces on the graphics card. Each bends to the wind, the bass and your wake.
- **A clean finish:** polished stone, crystal, glass and metal with crisp edges and true reflections. Only bark, grass and rock keep a natural grain. Fractals are built from clean angles, so they stand as halls and towers instead of crumbling into gravel.
- **The neural world:** a geometric lattice of neurons. Signals run along each axon, fire the cell and travel on to the next, slow and fast, in order and in time with your music. In some other worlds the carved lines and lamps carry the same signals.
- **Always a light:** every world has a glow, a sun, windows or lamps to fly toward.
- **Four realistic flyers:** an eagle-winged human with three rows of feathers, a wet-skinned dolphin, a manta ray with true shoulder markings, and a glass orb with living plasma inside.
- **Light that keeps time:** glowing objects pulse with the beat, bar and bass of your music. Daylight stays steady, and in bright scenes objects stay unlit.
- **Weather and hours:** rain, snow, thunderstorms, first light, sunsets and moonlight, all of them occasional.
- **Never the same twice:** the game remembers the shape, pattern and colors of the last 500 worlds you saw, across launches, and steers away from them.
- **Gradual change:** there is only ever one world on screen. When a world changes, its surfaces draw back into threads while the next world grows out of threads in the same space, and light, air and color glide across over about fifteen seconds. Worlds that share a structure reshape into each other over half a minute. Each new picture seeps through the last one along your flight, the way MilkDrop feeds every frame into the next.
- **Endless dives:** head for any shape and its surface starts to open by itself: pinpricks first, then rooms, then rooms within rooms. It grows as you come, and you sink in for ever. Nothing is swapped, dimmed or cut out. Turn away and it closes again. Foam becomes bubbles within bubbles, galaxies become globes made of globes, cathedrals become arches within arches. Only your own heading moves you. After half a minute or so the structure thins and the next world grows inside it.
- **Walls too:** pillars, cliffs, floors and hills do the same.
- **True scale:** giants so far off that they fade into the sky, with tiny lit windows at night, and flocks of birds wheeling around great shapes. When a vast space opens in front of you, the haze lifts.
- **Builds and drops:** when the bass falls away the world holds its breath. When it returns, shapes crack open, the haze clears, and whatever you are nearing opens into its world.
- **A real camera:** 35 mm in flight, or pick 17 to 135 mm under **More > Lens**. **Study the shape ahead** circles it at 85 mm. Shortcuts: **C** changes lens, **O** circles, **9** starts a dive.
- **Light in the air:** sun shafts and lamplight fill the haze, and whatever stands in the way cuts a shadow through it. See [docs/rendering.md](docs/rendering.md) for what is and is not simulated.
- **Clean surfaces:** each surface is one material. Its shape is shown by light and shadow, never by stains, and no film or picture is painted on anything.
- **Color:** palettes are built in Oklab around formal harmonies: complements, split complements, triads and close neighbors. Warm light throws cool shade, and cool light warm shade. The music sets how strong and how warm it all is.
- **Ray tracing:** worlds are traced on your graphics card, with soft shadows, reflections and lamps that cast shadows. Objects and the flyer shade the world, and the world shades them. Light bounces and picks up color from walls, and sunlight through stained glass colors the stone.
- **Air:** volumetric clouds, mist, smoke, god rays and nebulae.
- **Surfaces:** carved relief from 18 known geometries (asanoha, honeycomb, sunflower, golden spiral and more), PBR textures, sky-captured lighting and filmic color grades.
- **Terrain:** heightmaps worn down by simulated rain.
- **Speed control:** the game watches its own frame rate and trades detail to stay above 50 frames a second.

## Music

Each world composes its own music from its geometry. You can also choose Ambient, Minimal, House or Dark techno, and the style decides which worlds appear, what time of day it is there and how it is filmed.

### Your own music

Play anything: Spotify, rekordbox, Apple Music, a video. The app hears your Mac's output directly, with no screen sharing, microphone or virtual sound card.

- The beat, energy, brightness and key shape the world, and drops and new sections bring new worlds.
- Spotify and Apple Music also tell the game when the song changes, so a new world grows from the new song.
- In **More** you can listen to everything, only Spotify, or only rekordbox.
- If the music stops, a built-in style takes over until you press play.

Sound is analysed on your own computer. It is never recorded or sent anywhere.

## Comfort

The colors and motion are intense. Brightness changes are slow swells, and the journey and fast-beat tests stayed under three flashes a second, but that is not a medical guarantee. If you are sensitive to flashing light, take care. If your Mac is set to reduce motion, the game starts calmer.

## Your own pictures and film

In **More**, add a tileable surface texture, a sky panorama, or a video that plays across the whole sky and lights the world. See [docs/higgsfield.md](docs/higgsfield.md) for prompts.

## Without installing

`index.html` also runs on its own in Chrome.

## How the music works

[docs/geometry-music-engine-report.md](docs/geometry-music-engine-report.md)
