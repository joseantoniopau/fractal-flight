# Geometry-driven procedural music engine

Research and design report for *Breathing fractal worlds* · 30 December 2026

**How to read the evidence labels**

- **[Established]** mathematics or settled fact
- **[Supported]** backed by published experiments or widely used practice
- **[Measured]** tested in this project's prototype; the test is described in section 15
- **[Speculative]** a creative proposal with no evidence yet

---

## 1. Executive summary

**Build it. Geometry should choose, and music theory should decide what it may choose from.** A first version already runs in the game: tap Sound and each world plays music composed from its measured shape.

Main findings:

1. **Constrained choice is the right core idea.** The dice game works because every option at a given position does the same harmonic job. The prototype keeps that rule and replaces the dice with a seed, the session and the player's position.
2. **Most of the 20 proposed mappings should be dropped or merged.** Five geometric readings are enough for this game. Vertices, edges and face angles do not exist in a fractal.
3. **A mapping can look principled and still do nothing.** The first version turned room size into a key by semitones. Similar worlds then got barely related music (correlation 0.05). Mapping size along half the circle of fifths raised it to 0.43 (permutation test, p = 0.002). **[Measured]**
4. **Uniqueness has to be enforced.** The prototype refuses any exact phrase used in the last 24. In a 102-minute test it played 1,039 phrases, 402 of them distinct, and no exact repeat came closer than 25 phrases apart. **[Measured]**
5. **The brief's dice-game total is disputed.** Sources disagree on whether bar 16 has one option or two, giving about 380 or 759 trillion waltzes.
6. **Cost is negligible beside the graphics.** Reading a world's shape takes about 1.3 ms, once. **[Measured]**

**The biggest open question is human:** nobody has yet tested whether players hear the connection, or enjoy it for an hour. Everything measured so far concerns notes, not listeners.

---

## 2. Feasibility assessment

| Goal in the brief | Verdict | Why |
|---|---|---|
| Geometry influences music in real time | Feasible, working | Slow readings set identity, fast readings set intensity |
| Every world has its own identity | Feasible, working | 39 of 40 test worlds had a distinct combination of key, mode, pulse and motif |
| Same world is recognisable on return | Partly shown | A session's nearest match among 200 was the same world 64% of the time; chance is 2% |
| Every playthrough differs | Feasible, working | A session seed varies the arrangement |
| Exact replay for debugging | Feasible, working | Same seed and inputs gave identical notes in all 40 worlds tested |
| Players intuitively learn the link | Unknown | Needs listening tests |
| "The same mathematics governs sound and image" | True only in part | Breath, pulse count and key placement are shared. Harmony rules come from musical culture, not from the fractal |

---

## 3. Historical and mathematical research

### 3.1 The dice game, with corrections

- **Attribution.** The game is linked to Mozart but unconfirmed. Hook calls the attribution somewhat dubious [1]. CMU's textbook also says it is unconfirmed [2].
- **Date.** The brief says 1793. Hook gives 1793 [1]; other accounts give 1792 [3]. Treat it as 1792 or 1793, depending on the edition.
- **Structure.** 176 one-bar fragments, 16 positions, two dice per position [2]. **[Established]**

**How many waltzes?**

| Source | Bar 8 | Bar 16 | Total |
|---|---|---|---|
| Naive count | 11 | 11 | 11^16 = 45,949,729,863,572,161 |
| Hook [1], and the brief | 1 | 1 | 11^14 = 379,749,833,583,241 |
| Zbikowski, via Wikipedia [3] | 1 | 2 | 2 × 11^14 = 759,499,667,166,482 |

I could not settle this without comparing the printed editions. Repeat-ending bars in bar 16 may explain the difference.

**Two dice are not a fair picker.** A total of 7 is six times as likely as 2 [2]. Each roll carries 3.27 bits of information, not the 3.46 bits of 11 equal options. Across 14 free bars that is 45.8 bits, equivalent to about **63 trillion** equally likely waltzes. This is my calculation. **[Established]**

**The lesson for the game:** two random waltzes match at any given free bar about 11% of the time. An enormous total does not stop music from sounding the same.

**The game also has a second half.** Princeton's version adds a 16-bar trio chosen by one die from 96 fragments, multiplying the naive total by 6^16 to over 10^23 [17].

**Can it serve as a proof of concept?** Yes, for the structure: fixed positions with interchangeable parts. The prototype borrows only that structure and uses no original bars.

### 3.2 Tuning and ratios

Simple ratios describe the main intervals exactly. Equal temperament approximates them: **[Established]**

| Interval | Ratio | Error in equal temperament |
|---|---|---|
| Fifth | 3:2 | 2.0 cents flat |
| Major third | 5:4 | 13.7 cents sharp |
| Minor third | 6:5 | 15.6 cents flat |

Stacking 12 pure fifths overshoots seven octaves by 23.5 cents, the Pythagorean comma. Pure tuning therefore drifts as harmony moves.

**Recommendation:** compose in equal temperament. If purer chords are wanted later, retune each chord to its own root and return to the fixed root at each cadence, so drift cannot accumulate.

**Challenge to the brief:** consonance is not a universal law waiting to be found in geometry. The Tsimane', who had little contact with Western music, rated consonant and dissonant chords as equally pleasant [4]. Consonance is a good design choice for this audience, not a mathematical guarantee.

### 3.3 Golden ratio and Fibonacci

**Weak evidence; use sparingly.** The best-known case is Lendvai's analysis of Bartók. Roberts reviewed it and judged the claim of deliberate Fibonacci structure a stretch, citing problems such as an 88-bar score counted as 89 [5].

It remains a usable way to place a climax at about 62% of a section. It has no known advantage over 60% or 65%. **[Speculative]**

### 3.4 Geometry inside music theory

- **Chords as points in space.** Tymoczko models chords as points in an orbifold, where short lines are smooth chord changes [6]. **[Established]** This gives the engine its rule: prefer the shortest move.
- **Tonnetz and neo-Riemannian moves.** Cohn describes three operations that link major and minor triads while moving very few notes [7]. Good for future dreamlike key changes; not yet in the prototype.
- **Euclidean rhythm.** Spreading *k* hits evenly over *n* steps reproduces many traditional rhythms. E(3,8) is the Cuban tresillo and E(5,8) the cinquillo [8]. **[Established]** This is the most useful bridge from a count in space to a rhythm.

### 3.5 What listeners actually connect

| Pairing | Evidence |
|---|---|
| High pitch and high position | Strongest effect in Evans and Treisman, about 24 ms faster responses [9] |
| High pitch and small size | Smaller effect, about 11 ms [9] |
| High pitch and angular shape | Reported in earlier work cited by the same paper [9] |
| Fractal dimension and musical complexity | No evidence found |
| Surface area and harmonic richness | No evidence found |

A review of 179 sonification publications found pitch the most used dimension by far, and found that few studies properly tested their mappings [10]. **Mapping data to sound is common. Showing that people hear it is rare.**

### 3.6 Generative and adaptive music

- **Eno** made *Music for Airports* from tape loops of different lengths that keep realigning [11]. **Xenakis** used probability to shape masses of sound [11]. Eno's approach suits this game; Xenakis suits storms and transitions.
- **Markov chains** can wander past a cadence. Pachet and colleagues showed how to generate Markov sequences that are guaranteed to meet a class of set constraints [12].
- **In games**, most commercial systems are rule-based and built for one title. A 2025 survey found academic systems often too experimental or costly to adopt [13]. That supports starting with rules.
- **Matching the game state helps, tentatively.** In a study of 29 people, matched music was preferred over static music for engagement and quality, but each comparison had only 9 or 10 participants [14].
- **Repetition.** A 2025 thesis found expressive variation was less noticeable in play than in isolated listening, yet still changed how repetitive the music seemed [15].

---

## 4. Existing game architecture

| Item | Current state |
|---|---|
| Platform | One self-contained web page, WebGL 2, no libraries |
| World | A code seeds a *genome*: one of ten fractal families, including galaxies, forests, light cathedrals and gothic crypts, plus shape, colour, light and breathing |
| Geometry access | A distance function in the shader, with a JavaScript twin used for steering |
| Twin accuracy | Median difference below 0.0000001 in all ten families **[Measured]** |
| Breathing | A cycle of 5.5 to 8.5 seconds that bends shape, light and camera |
| Previous audio | A placeholder drone, now replaced |
| Creatures and objects | Jellyfish, serpents, moths, shells, lotuses and cones, plus rare faces that move their mouths with the music |
| Outside sound | This computer's audio, a microphone or a music file can grow the worlds |

**The JavaScript twin is what makes this practical.** The music can ask "how far is the wall in this direction?" without waiting for the graphics card.

**Available geometry:** distances, open directions, roughness, symmetry, player speed and clearance.
**Not available:** vertices, edges, faces, object volumes and separate objects. A fractal has no parts to count.

---

## 5. Geometry-to-music mapping

### 5.1 In use

| Reading | How it is measured | Musical result | Evidence |
|---|---|---|---|
| **Openness** | Average length of 64 rays | Key, brightness of mode, register, reverb | Size to pitch: Supported. The rest: Speculative |
| **Roughness** | Estimated fractal dimension | Darker mode, four-note chords | Speculative |
| **Openings** | Peaks in a ring of 24 distances | Pulses in the rhythm; length of the motif | Speculative, but countable by eye |
| **Outline** | The same ring, ranked | The world's melody | Speculative |
| **Breath** | The world's own cycle | Tempo: two bars per breath | Shared by design |
| **Clearance and speed** | Live | Intensity: calm, lively, intense | Supported in general form |
| **Open direction** | Live, one of six | Nudges chord and phrase choices | Speculative |

### 5.2 Every mapping in the brief

| Brief's property | Decision |
|---|---|
| Vertices, edges, internal angles | Drop: they do not exist here |
| Surface area, volume, radius, circumference | Merge into openness |
| Symmetry | Keep: a mirrored outline makes a mirrored melody |
| Rotational symmetry | Replaced by counting openings, which vary more between worlds |
| Spatial coordinates | Keep only as a six-way direction; raw coordinates give noise |
| Distance between objects | Replaced by clearance |
| Fractal dimension | Keep as roughness |
| Curvature | Later: its value is untested |
| Object velocity, rotation speed | Player speed drives intensity, not tempo |
| Intersections, transformations | Later: need separate objects |
| Topological connectivity | Drop for now: costly to compute, hard to hear |
| Recursion | Later: nested motifs |
| Proportions as frequency ratios | Drop: gives arbitrary, often sour intervals |

**Why speed does not change tempo:** tempo is tied to breathing. Changing it with every turn would break the clearest link between sound and image.

---

## 6. Formulas and algorithms

**Normalising.** Each reading is converted to its percentile among 240 random worlds, giving an even spread from 0 to 1. Without this, most worlds sound average. Galaxies are measured at 4.5 times the scale, because nothing in them is close.

**Fractal dimension.** Sample 1,600 points near the start. Let V(ε) be the share within ε of a surface, for ε = 0.16, 0.08, 0.04 and 0.02:

```
D = 3 − slope of log V(ε) against log ε
```

This is the Minkowski estimate. **[Established]** as a method, but approximate here, because the distance function gives a safe lower bound rather than the true distance.

**Key and mode.** With openness *o* and roughness *d*, both 0 to 1:

```
key  = 2 + 7 × round(6o)   (mod 12)      walks half the circle of fifths
mode = floor(6 × (1 − (0.55o + 0.45(1 − d))))
order: Lydian, Ionian, Mixolydian, Dorian, Aeolian, Phrygian
```

Cathedrals always use Lydian or Ionian. Crypts, and the tightest, roughest worlds, use Aeolian or Locrian and are marked *uneasy*.

*Half* the circle matters. On a full circle, the most open and most closed worlds end up in neighbouring keys.

**Tempo.** Beats per minute = 480 ÷ breath length in seconds.

**Rhythm.** With *k* openings and *n* steps, step *i* sounds when `(i × k) mod n < k`. *n* is 12 when *k* divides by three, otherwise 16.

**Chord choice.** Each allowed chord gets a weight:

```
weight = exp(−0.16 × total semitones moved) × preference × recency penalties
```

The smoothest voicing is found by trying every way to match four notes to four voices.

**Melody.** Take the outline motif. Apply one change: none, invert, reverse, shorten, rotate or nudge. Snap strong notes to the chord. Reject it if it matches any of the last 24 phrases.

---

## 7. Harmonic governance

| Rule | Status |
|---|---|
| All pitched notes stay in the world's scale | Enforced, except a rare off-key moan in uneasy worlds |
| Strong melody notes belong to the chord | Enforced |
| Eight-bar form: home, away, home, away, home, away, tension, home | Enforced |
| Diminished chords are rare | Weighted to 12%, but favoured in uneasy worlds |
| Voices move as little as possible | Average 1.16 semitones per voice **[Measured]** |
| Recent chords are less likely | Weighted |
| Intensity changes only on bar lines | Enforced, with separate up and down thresholds |
| Register limits per instrument | Enforced |
| Key change within a world | Not built |

The in-scale and chord-tone results in section 15 confirm that the rules work as coded. They do not show that the music is good.

---

## 8. Composition architecture

```
World code ──► Shape survey (once) ──► Musical identity (fixed)
                                             │
Player: clearance, speed, direction ──► Composer, one bar at a time
                                             │
Rules: form, voice leading, novelty ─────────┤
                                             ▼
                              Notes ──► Synth voices ──► Room
                                             │
                                             └──► light pulses in the world
```

The composer contains no audio code. It takes a seed and live readings and returns notes, which makes it testable and portable to another engine.

### Three approaches compared

| | A. Rules and seeds | B. Fragment library | C. Learned model |
|---|---|---|---|
| How | Notes generated from rules | Recorded or written pieces with entry and exit tags | Neural network generates music |
| Sound quality | Limited by the synth | Best | Variable |
| Link to geometry | Direct | Chooses between fragments | Hard to control |
| Exact replay | Yes | Yes | Difficult across devices |
| Download size | Almost nothing | Large | Very large |
| Work needed | Tuning | Composing hundreds of fragments | Training data and rights |

**Recommendation: A now, then add B for texture.** Keep generated harmony and rhythm, and layer original recorded sounds that follow the current chord. Avoid C for this game.

---

## 9. Deterministic seeds

```
World code
  ├─ Shape survey ─► Identity: key, mode, motif, pulse       same every visit
  └─ World code + session
        └─ + bar number + open direction ─► this bar's choices   varies
```

- **Replay needs three things:** world code, session seed, and the log of live readings per bar. The composer keeps that log.
- **Simplified from the brief:** six seed levels became three. Region and geometry seeds have no meaning while a world is a single continuous shape.
- **Risk:** some browser maths functions can differ slightly between devices, so a borderline reading might round differently. Replay is proven only on the same browser. For cross-device replay, store the identity instead of re-measuring it.

**Two kinds of uniqueness**

| | Meaning | Status |
|---|---|---|
| Mathematical | The exact note sequence is new | Enforced for 24 phrases |
| Perceptual | It *feels* new | Not measured; needs listeners |

---

## 10. Adaptive gameplay

This game has no combat, puzzles or death, so those rows of the brief do not apply.

| Moment | Response | Status |
|---|---|---|
| Drifting in open space | Pads, sparse notes | Built |
| Close to walls, or fast | More pulses, moving bass, light percussion | Built |
| Breathing in and out | Filter opens and closes | Built |
| Strong notes and bass hits | The world's light pulses | Built |
| New world | Old music fades into its echo; new music starts on an in-breath | Built |
| Uneasy worlds | Locrian or Aeolian mode, detuned pads, a heartbeat off the grid, long silences | Built |
| Holding boost | Rising wind, brighter filter, more notes | Built |
| Entering a huge chamber | One wide chord and longer echo | Proposed |
| Stopping still | Fade to near silence | Proposed |
| Returning to a world | Its melody first, alone | Proposed |

---

## 11. Audio rendering

**Use the browser's built-in Web Audio.** It needs no licence and no download, and runs locally.

- **Voices:** pad, bass, plucked arpeggio, bell, soft tick, low thump.
- **Timing:** notes are queued ahead on the audio clock. Google's guidance suggests a 25 ms timer with about 100 ms of lookahead, and a longer window for heavy pages [16]. This game is graphics-heavy, so it uses 60 ms and 350 ms.
- **Trade-off:** intensity can only respond at the next bar, up to about 4.6 seconds later. Immediate accents should use a separate, unquantised sound layer.

| Alternative | View |
|---|---|
| FMOD, Wwise | Strong for authored music. Not worth it while music is generated from rules |
| MIDI output | Useful later for exporting a journey |
| Granular synthesis | Best next step for richer texture |
| Physical modelling | Appealing for struck glass or stone, but heavier |

---

### Geometry as the score

Two of fifteen known geometries now rule each world. One carves its surfaces and one fills its sky, and each controls a different part of the music, so every world combines two rules. **[Built]**

| Geometry | What it controls in the music |
|---|---|
| Hexagons: asanoha, honeycomb, crystal lattice, flower of life | Chords move to neighbours that share two notes |
| Golden angle: sunflower, golden quasicrystal | Each beat lands 0.618 of a bar after the last; phrases last 5 bars, then 3 |
| Golden spiral | The melody climbs, then winds back down |
| Circle fractal | The motif sounds at three speeds at once |
| Branching limbs | The melody can fork, and a second voice grows from the fork |
| Growth rings | Phrases spread outward as echoes, further apart each time |
| Double helix | Two mirrored voices, half a bar apart |
| Snow crystal | One short rhythm, repeated and reflected around the bar |
| Wave field | Loudness and timing swell over eight bars |
| Cell mosaic | Each region of space favours its own chords |
| Sphere packing | Single round tones from the overtone series |

In 6,400 test bars, 99.9% of notes stayed in the scale, none of 3,894 phrases repeated exactly, and the same world always wrote the same music. **[Measured]** Whether listeners can hear which geometry is playing is untested.

### Growing worlds from outside music

The same link now runs backwards: a song can create the world.

| Heard in the song | Shapes the world |
|---|---|
| Energy | Kind of world: crystals and temples when hot, foam and cathedrals when mellow |
| Major or minor | Pale cathedrals or dark crypts; warm or narrow palettes |
| Key | Main hue |
| Tempo | Length of a breath, a whole number of beats |
| Bass, beats, treble | Swelling walls, light pulses, sparkle and dust |
| A drop | A burst of speed |
| New section or song | A new world |

I tested this on eight synthetic songs with known answers. Tempo was right in seven and exactly half in the eighth. Key was right in four, the closely related major or minor in three, and a fifth away in one. A new song was spotted straight away, and a new section about 3 seconds late. **[Measured]** Real recordings are untested and will be harder.

**On a Mac,** Chrome can share all system sound. Published reports say this needs Chrome 142 and macOS 14.2 or later. A native app could use Apple's Core Audio taps and avoid the sharing prompt.

## 12. Performance

| Measure | Result | Note |
|---|---|---|
| Shape survey | About 1.3 ms per world | Average of 240 worlds |
| Composing a bar | 0.1 ms or less | 99th percentile of 6,400 bars |
| Composing and queuing a bar | 0.7 to 2.6 ms | Live page, a few samples |
| Rendering audio | About 10 to 14 times faster than real time | Three pieces, 32 kHz |
| JavaScript memory | About 10 MB for the whole page | Rounded by the browser |
| Reported output latency | 23 ms | Test machine without speakers; not meaningful for phones |

These came from a cloud computer with no graphics card. **Phone battery, heat, frame rate and real audio latency are untested.**

---

## 13. Licensing

This is general information, not legal advice.

- **The dice game's 18th-century music** is in the public domain in most places by age. Modern editions, recordings and typesetting may be protected separately. The prototype uses none of it.
- **Rhythms, scales, chord progressions and mathematical methods** are generally treated as ideas rather than protected works.
- **Everything heard in the game** is synthesised by its own code.
- **FMOD and Wwise** both have free tiers with budget limits. Secondary sources in 2026 report about $600,000 (FMOD, with a revenue cap) and $250,000 (Wwise). I could not read either vendor's price page, so check before relying on these.
- **Player music files** stay on the player's device.
- **Ownership of generated music** varies by country. Decide it before offering exports.

---

## 14. Proof of concept

**Built and playable.** Enter these codes under More, then Visit code:

| Code | World | Music |
|---|---|---|
| `TEST0` | Lucid galaxy of echoes | A♭ Mixolydian, 59 bpm, 2 pulses in 16 |
| `TEST1` | Tangerine cathedral of mirrors | E Lydian, 59 bpm, 3 pulses in 12 |
| `TEST7` | Liquid highland of moths | B Mixolydian, 66 bpm, 2 pulses in 16 |

| Brief's requirement | Status |
|---|---|
| Three structures and three identities | Done; ten families |
| Geometry-derived parameters | Done |
| Harmonic compatibility | Done |
| Real-time geometric transformation | Partly: breathing is linked, but slow morphing does not yet change the notes |
| Player interaction | Done |
| Reproducible seeds | Done |
| Multiple variations | Done |
| Seamless transitions | Built, not yet judged by ear |
| Repetition control | Done for exact repeats |

---

## 15. Testing and validation

### Done

| Test | Result |
|---|---|
| Same seed and inputs give the same notes | Pass, 40 of 40 worlds |
| Notes in scale | 99.9% across 6,400 bars; the rest are deliberate |
| Strong melody notes in the chord | 100% |
| Exact repeats within a 32-bar piece | 0 of 3,880 phrases |
| 102-minute session in one world | 1,039 phrases, 402 distinct; closest repeat 25 phrases, typical gap 168 |
| Same-world sessions are closer than different worlds | Average distance 0.16 against 0.41 |
| Similar shapes give similar music | See below |

**Does geometry matter, or is it decoration?** I compared differences in shape with differences in note content across 120 worlds, then shuffled the pairings 499 times.

| Key mapping | Correlation | Best shuffled result |
|---|---|---|
| Semitones (first version) | 0.05 | 0.09 |
| Full circle of fifths | 0.23 | 0.06 |
| **Half circle of fifths (now in use)** | **0.43** | **0.06** |

The score depends on the mix of worlds: it ranged from 0.21 to 0.46 as new kinds were added. The half circle won every time.

**Two honest limits.** The measure looks only at which pitches are used, not rhythm or melody. And sessions of one world still match each other when it is given another world's shape (65% against 64%, so no difference). Recognition comes from *having* a fixed identity; geometry only makes related worlds sound related.

### Still needed

| Question | Method | Pass mark |
|---|---|---|
| Can people match music to its world? | Hear one piece, pick from two worlds; 24 or more people | Clearly above 50% |
| Do they notice the link unprompted? | Interview after 15 minutes of play | A third mention it |
| Is it better than random music? | Geometry-led against shuffled, same engine | Preferred for fit |
| Does it tire people? | 45-minute sessions, rating every 10 minutes | No steady decline |
| Does it run well? | iPhone and Mac: frame rate, dropouts, battery | No audible dropouts |

Set the pass marks before testing. The third test is the most important: if shuffled geometry is liked just as much, the central idea is not earning its place.

---

## 16. Roadmap

| Phase | Work | Finish line |
|---|---|---|
| **1. Listen** | Play it on your phone and Mac; tune balance and voices | You would leave it on |
| **2. Prove the link** | Run the matching and shuffled tests | A yes or no on the core idea |
| **3. Deepen** | Tonnetz key changes, granular texture, still-moment silence, landmark chords | Each addition beats the previous version side by side |
| **4. Transform** | Music follows slow morphing; returning worlds open with their melody | People recognise a revisited world |
| **5. Share** | Save and replay a journey, export audio | Replay matches on another device |

Do phase 2 before phase 3. Adding features to an unproven link wastes effort.

---

## 17. Risks, open questions and recommendations

| Risk | Response |
|---|---|
| Players do not hear the connection | Test early; favour the pairings in 3.5 |
| Everything sounds pleasant but the same | Add contrast: silence, darker modes, rare key changes |
| Synth sounds thin on phone speakers | Add original recorded layers |
| Response lags by a bar | Add instant accents for big moments |
| Clicks or gaps on slower phones | Increase lookahead; reduce voices |

**Assumptions in the brief I would challenge**

1. *"Geometric relationships can become consonant intervals."* They can, but arbitrary ratios mostly give out-of-tune ones. Let geometry pick from a scale.
2. *"Every structure should have a musical identity."* If everything is special, nothing is. Give identity to worlds and landmarks.
3. *"The soundtrack should emerge from mathematical laws."* The rules that make it sound like music are cultural and hand-tuned. Saying so openly leads to better decisions.
4. *"379 trillion variations"* measures storage, not experience.

**Settled:** the music may be unsettling. It now is in crypts and in the tightest, roughest worlds.

**Open questions**

- Should returning to a world replay the same opening, or a new arrangement?
- Is this only for the fractal game, or a reusable engine?

---

## 18. Citations

**Pages opened and read for this report** (in full, in part or as an abstract)

1. Hook, J. (2007). *Why Are There Twenty-Nine Tetrachords? A Tutorial on Combinatorics and Enumeration in Music Theory.* Music Theory Online 13.4. https://www.mtosmt.org/issues/mto.07.13.4/mto.07.13.4.hook.html
2. Carnegie Mellon University. *Computer music textbook, chapter 14: Probability in music.* https://www.cs.cmu.edu/~15322/book/ch14/00.html
3. Wikipedia. *Musikalisches Würfelspiel*, citing Zbikowski (2002). https://en.wikipedia.org/wiki/Musikalisches_W%C3%BCrfelspiel
4. *Indifference to dissonance in native Amazonians reveals cultural variation in music perception.* Nature 535 (2016), abstract. https://pubmed.ncbi.nlm.nih.gov/27409816/
5. American Mathematical Society blog (2021). *Did Bartók use Fibonacci numbers in his music?* https://blogs.ams.org/jmm2021/2021/01/08/did-bartok-use-fibonacci-numbers-in-his-music/
6. Tymoczko, D. (2006). *The Geometry of Musical Chords.* Science 313, abstract. https://collaborate.princeton.edu/en/publications/the-geometry-of-musical-chords/
8. Toussaint, G. (2005). *The Euclidean Algorithm Generates Traditional Musical Rhythms.* https://cgm.cs.mcgill.ca/~godfried/publications/banff.pdf
9. Evans, K. and Treisman, A. (2010). *Natural cross-modal mappings between visual and auditory features.* Journal of Vision. https://pmc.ncbi.nlm.nih.gov/articles/PMC2920420
10. Dubus, G. and Bresin, R. (2013). *A Systematic Review of Mapping Strategies for the Sonification of Physical Quantities.* PLoS ONE. https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0082491
12. Pachet, F., Roy, P. and Barbieri, G. (2011). *Finite-Length Markov Processes with Constraints.* IJCAI, abstract. https://ijcai.org/proceedings/2011/113
13. Luo and Reiss (2025). *Procedural Music Generation Systems in Games.* https://arxiv.org/pdf/2512.12834
14. MetaCompose checkers study. https://core.ac.uk/download/199459452.pdf
15. Worrall, K. (2025). *Expressive Performance Rendering for Reduced Music Repetition in Video Games.* PhD thesis, University of York, abstract. https://etheses.whiterose.ac.uk/id/eprint/38684/1/Worrall%20PhD%20Thesis%202025.pdf
16. Wilson, C. *A tale of two clocks.* https://web.dev/articles/audio-scheduling
17. Princeton University (2004). *COS 126: Mozart waltz generator.* https://www.cs.princeton.edu/courses/archive/fall06/cos126/assignments/mozart.html

**Seen only as search excerpts; read before relying on them**

7. Cohn, R. (1997). *Neo-Riemannian Operations, Parsimonious Trichords, and Their "Tonnetz" Representations.* Journal of Music Theory 41.1.
11. *Music and Artificial Intelligence: Artistic Trends* (2025), on Eno and Xenakis. https://arxiv.org/pdf/2508.11694

**Not reviewed:** the IMSLP scores listed in the brief, and the FMOD and Wwise price pages, which could not be read.
