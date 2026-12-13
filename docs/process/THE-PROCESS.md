# SPX90II for Max — the process

**From the Yamaha SPX90 II (1987) to SPX90II for Max 1.0 (2026)**
A research application: the digital re-implementation of an original 1980s effects unit, improved, with more effects, new controllers and presets for live performance — **programmed with artificial intelligence**: Claude Code (Anthropic) read Yamaha's documents and wrote the code, ChatGPT Codex (OpenAI) reviewed it, and the composer asked, listened and decided.

Joan Bagés Rubí · [www.joanbages.com](https://www.joanbages.com) · 2026

---

## Contents

1. [Why this exists](#1-why-this-exists)
2. [Made with AI: one composer and two AI programmers](#2-made-with-ai-one-composer-and-two-ai-programmers)
3. [The original unit](#3-the-original-unit)
4. [The method](#4-the-method)
5. [From the circuit to the code](#5-from-the-circuit-to-the-code)
6. [Inside the patch](#6-inside-the-patch)
7. [The programs](#7-the-programs)
8. [The path, version by version](#8-the-path-version-by-version)
9. [Playing it: MIDI and the Arturia MiniLab 3](#9-playing-it-midi-and-the-arturia-minilab-3)
10. [Presets: a piece, sound by sound](#10-presets-a-piece-sound-by-sound)
11. [Differences from the original](#11-differences-from-the-original)
12. [What only a real unit can tell](#12-what-only-a-real-unit-can-tell)
13. [On stage: a…Chillida](#13-on-stage-achillida)
14. [Credits, tools and licence](#14-credits-tools-and-licence)

![From 1987 to 2026](img/D1-timeline.png)

---

## 1. Why this exists

The Yamaha SPX90 II is one of the sounds of the late 1980s: its reverbs, its pitch shifters, its 2-second FREEZE sampler are written into many pieces of mixed music, and the units themselves are getting old. The goal was to rebuild it in software — in **Max 8**, where much live electronics already runs — so that a piece does not depend on a 1987 unit, and so that anyone can study, play and extend the instrument.

It is not an imitation by ear. It is a **translation, document by document**, of Yamaha's user manual, service manuals and analogue schematic: every component becomes a formula, every table becomes a list of values, and everything Yamaha never published — the microprograms inside the DSP chip — is marked as a reconstruction.

It is also an experiment in **programming musical applications with AI**. The question was simple: can an AI read the documents of a 1987 machine — manuals, tables, an analogue schematic — and turn them into a new instrument, with a composer in charge of every decision? The code was written by **Claude Code** (Anthropic) from Yamaha's documents and the composer's requests, reviewed by a second AI, **ChatGPT Codex** (OpenAI), and judged by ear (section 2).

Once the original was in place, the rack was **improved**: nine new effects (EXTRA programs 91–99), a looping FREEZE, MIDI device selection, full control from a modern controller (the Arturia MiniLab 3) and a list of **presets** to play a piece sound by sound with a foot switch.

## 2. Made with AI: one composer and two AI programmers

![How it was made](img/D8-how-it-was-made-with-AI.png)

Three participants, with separate roles:

| Who | Role |
|---|---|
| **Joan Bagés Rubí**, composer | chose the project and the sources; asked for every step in plain words (in Catalan); listened to every version and decided what stays, what changes and what goes; tests the patch in Max 8 and uses it on stage |
| **Claude Code** (Anthropic) | read Yamaha's user manual, service manuals and schematic; turned each component and table into formulas and values; wrote the gen~ (GenExpr) engine, the JavaScript front panel and the Max patch; built the simulator, the tests and the calibration tool; opened the patch in Max 8 on the composer's computer to try it; wrote this documentation, the diagrams and the videos |
| **ChatGPT Codex** (OpenAI) | read the whole folder independently, twice (on v0.6 and on v1.0); reported concrete errors, each with a failure scenario; then checked that every fix works |

### How one step worked

1. **Ask.** The composer says what he wants — "FREEZE should loop", "a window with the presets of a piece" — and, when the original unit is concerned, which Yamaha document to follow.
2. **Translate.** Claude Code finds the page, the component or the table, and turns it into a formula or a list of values. What Yamaha never published is marked HYPOTHESIS (section 4).
3. **Check.** The new code runs in the simulator (`tools/sim/gensim.js`) and the tests (`tools/tests`); the reverbs are measured with impulse responses (`tools/calibration`); then the patch is opened in Max 8.
4. **Listen.** The composer plays it and decides. No test can say whether a reverb sounds right.
5. **Review.** At milestones, ChatGPT Codex reads the code without having written it (`docs/codex-review.md`).
6. **Fix.** Claude Code fixes what Codex found, and Codex verifies the fixes.

### What the AI got wrong, and what found it

| When | The error | Found by | Fixed |
|---|---|---|---|
| v0.1–v0.4 | the emphasis filter had been estimated (4420 / 10,300 Hz, +7.3 dB) instead of computed from the components | drawing the plate of the circuit (v0.5) | recalculated from the schematic: 3092 / 10,281 Hz, +10.4 dB |
| v0.6 | three errors: the 31.25 kHz clock at low sample rates; FREEZE and gates resuming old states after a program change | ChatGPT Codex, first review | v0.7 |
| v0.7 | the reverb DELAY arrived 8.9 ms late | the calibration tool | v0.7 |
| v1.0 | preset changes reported as saved when the file could not be written; quiet integer WAV files mis-scaled by the calibration tool | ChatGPT Codex, second review | v1.0, verified by Codex |

The lesson is the method: an AI that writes code needs checks it does not control — the documents, a simulator, measurements, a second AI and a pair of ears.

### What stays human

- **What to build, and what to leave out.** In v0.9 a synthesiser and a drum machine were built into the rack; they worked, but the composer moved them out to their own instrument, *Beat the Time*, and the rack became a pure audio processor again.
- **The listening** — every version was judged by ear.
- **Honesty about guesses**: every hypothesis is written down instead of being hidden.
- **The music**: the first piece to use the patch is *a…Chillida* by Mercè Capdevila (section 13).

### In numbers

| | |
|---|---|
| 319 | elements of Yamaha's documents annotated, each with a status (v0.5) |
| 2,509 | lines of GenExpr in the gen~ codebox: the 30 programs of 1987 and 9 new ones |
| 1,158 | lines of JavaScript in the front panel: keys, LCD, memories, presets, MIDI |
| 2 · 5 | independent code reviews · errors found, all fixed and verified |

## 3. The original unit

The **Yamaha SPX90** (1985–86) was Yamaha's best-selling digital multi-effects unit: reverb, delay, chorus, pitch change and many other effects in one rack unit, for less than 100,000 yen. The **SPX90 II** (1987) is essentially the same unit with more memory — 2 seconds of delay instead of about half a second — and green key surrounds. Inside:

| | |
|---|---|
| Converters | 16-bit linear, **31.25 kHz**, effect band up to 12 kHz, with emphasis / de-emphasis |
| Input / output | mono in, stereo out |
| DSP | **YM3804** (64-step microprogram per sample: read memory, multiply by a coefficient, accumulate) |
| Modulation | **YM3807** (16-channel LFO added to coefficients and addresses) |
| Memory | 6 × MB81464 DRAM = **65,536 words = 2.1 s** at 31.25 kHz |
| Programs | 30 factory (ROM) + 60 user memories |
| Control | CPU 6303, LCD 16×2, MIDI (Program Change, notes for triggers and pitch) |

![The processor: microprogram, memory and modulation](../from-circuit-to-code/04-DSP-processor-and-memory.png)

## 4. The method

![The method](img/D2-method.png)

Four Yamaha documents were used as sources (they stay on the author's computer and are **not** distributed):

- the **SPX90 II user manual** — keys, utilities, every program and its parameters, the factory table, the early-reflection graph;
- the **SPX90 service manual** — specifications, block diagram, signal flow and the data tables of the two LSI chips;
- the **SPX90 II service manual** — the drawing of the front panel and the parts list (which fixes the memory size);
- the **schematic of the analogue section** — every resistor and capacitor of the input, converters, emphasis, relays and meter.

Every element taken from them was given a status:

| Status | Meaning |
|---|---|
| **EMULATED** | reproduced with the data of the document (values, ranges, formula or behaviour) |
| **APPROXIMATED** | reproduced, with a simplification or a detail that is not documented |
| **HYPOTHESIS** | own reconstruction: Yamaha never published how it works inside |
| **NOT EMULATED** | not emulated (or meaningless in digital form) |
| **ADAPTED TO MAX** | replaced by the natural Max equivalent (files, MIDI, sound card…) |

During the reconstruction (version 0.5) 319 elements of the documents were annotated in this way: 192 emulated, 36 approximated, 20 hypotheses, 16 not emulated, 47 adapted to Max and 8 informative.

The principle is simple. There are two kinds of things in a unit like the SPX90 II:

1. **What can be seen in the documents**: analogue components, specifications, tables of values, LCD texts, the behaviour of the keys. This can be translated precisely.
2. **What cannot be seen**: the 64-step microprograms inside the YM3804 that define each effect. Yamaha never published them, so the algorithms are reconstructed from the manual's descriptions, from the size of the memory and from the way the chip addresses it.

Every step was checked in four ways, so that the AI's work never depended on the AI alone: a **simulator** that runs the gen~ code sample by sample in JavaScript (`tools/sim/gensim.js`, with the tests in `tools/tests`), the **calibration** of impulse responses (`tools/calibration`), two **code reviews** with OpenAI Codex (on v0.6 and on v1.0, see `docs/codex-review.md`) and, finally, **Max 8** itself.

## 5. From the circuit to the code

![The signal chain](img/D4-signal-chain.png)

This is where the AI did its most visible work: Claude Code read the schematic component by component and wrote the code that replaces each block. Nine plates follow the signal through Yamaha's schematic and show that code next to the circuit:

| Plate | What it shows |
|---|---|
| [00 Overview](../from-circuit-to-code/00-overview.png) | the whole analogue section and where each block went in the patch |
| [01 Input](../from-circuit-to-code/01-input.png) | preamplifier and the logarithmic INPUT knob |
| [02 Filter and emphasis](../from-circuit-to-code/02-filter-and-emphasis.png) | from resistors and capacitors to a digital filter (and the v0.5 correction) |
| [03 Sampling, 16-bit A/D](../from-circuit-to-code/03-sampling-AD-16bit.png) | successive approximation and the 31.25 kHz clock |
| [04 DSP and memory](../from-circuit-to-code/04-DSP-processor-and-memory.png) | the YM3804, the circular memory and the modulation |
| [05 Output](../from-circuit-to-code/05-output-DA-de-emphasis.png) | D/A, filter, de-emphasis, aperture correction |
| [06 Relays](../from-circuit-to-code/06-bypass-and-mute-relays.png) | BYPASS and the start-up silence |
| [07 Level meter](../from-circuit-to-code/07-level-meter.png) | the 7-LED driver |
| [08 Early reflections](../from-circuit-to-code/08-early-reflections.png) | from the graph of the manual to a table of delays |

![Overview of the analogue section](../from-circuit-to-code/00-overview.png)

Two examples of the translation:

- **Emphasis.** The network of IC111 — R173 10 kΩ in parallel with R172 4.3 kΩ + C147 3.6 nF — gives a zero at 3092 Hz and a pole at 10,281 Hz: +10.4 dB in the treble before the converter, undone after it by the de-emphasis of IC104 (3128 / 10,696 Hz). In gen~ each network is a digital filter obtained by the bilinear transform, accurate to 0.4 dB up to 12 kHz.
- **Early reflections.** There is no circuit for them: the "blueprint" is a graph on page 26 of the user manual. Each bar was measured; the rule found is *time = DELAY + 10 ms + ROOM SIZE × pattern*, with 13 reflections per channel.

![Filter and emphasis](../from-circuit-to-code/02-filter-and-emphasis.png)

## 6. Inside the patch

![Inside the patch](img/D3-architecture.png)

The instrument is three files that live together:

| File | Layer | What it does |
|---|---|---|
| `SPX90II.maxpat` | Max patch | inputs (MIC / FILE), output level, MIDI IN, the windows PROGRAM LIST, HOW TO USE, MINILAB 3 MAP and PRESETS |
| `spx90ii.gendsp` | sound | one GenExpr codebox: the 31.25 kHz clock, emphasis, 16-bit A/D and D/A, 30 algorithms sharing one memory of 65,536 words |
| `spx90ii_panel.js` | front panel | the drawn unit you play: keys, LCD, LEDs, memories, presets, UTILITY, MIDI and the MiniLab 3 map |
| `spx90ii-memories.txt` · `spx90ii-presets.txt` | data | the memories 31–90 and the list of presets, written by the patch |

![The rack in Max 8](img/S1-rack.png)

## 7. The programs

![Programs and algorithms](img/D5-programs.png)

The 30 factory programs of 1987 call 22 algorithms (0–21). Their names, parameters, ranges and factory values come from the manual in every case; the colour says how much of the *inner structure* comes from the documents.

The **EXTRA programs 91–99** are new — they were never part of the SPX90 II — and run inside the same 1987 engine (31.25 kHz, 16 bits, 2.1 s of memory). Each one follows a documented technique:

| | Program | Based on |
|---|---|---|
| 91 / 98 | REVERSE DELAY / REVERSE IN | two read heads running backwards with Hann windows |
| 92 | DYN FILTER | the Mu-Tron III envelope filter (Mike Beigel, 1972) with a TPT state-variable filter (Zavalishin) |
| 93 | FREQ SHIFT | the Bode Frequency Shifter (Bode and Moog, 1972); Hilbert transformer by Olli Niemitalo |
| 94 | RING MOD | multiplication by a sine and its quadrature |
| 95 | SHIMMER | a pitch shifter inside the reverb loop (Eno / Lanois; Valhalla DSP, Eventide) |
| 96 / 97 | GRAIN FREEZE / GRANULAR | asynchronous granular synthesis (Barry Truax; Curtis Roads, *Microsound*) |
| 99 | RESYNTH | YIN pitch detection (de Cheveigné and Kawahara, 2002) + 16 oscillators (polyBLEP / polyBLAMP, Chowning FM) |

![The program list window](img/S2-program-list.png)

## 8. The path, version by version

| Version | What happened |
|---|---|
| **v0.4** | the 30 factory programs checked one by one against the user manual |
| **v0.5** | making the plates revealed a mistake: the emphasis had been estimated (4420 / 10,300 Hz, +7.3 dB). It was recalculated from the components of the schematic (3092 / 10,281 Hz) and corrected |
| **v0.6** | the rack becomes a stand-alone instrument; POWER only mutes the rack, with the 1.8 s start-up silence of the MUTE relay |
| **v0.7** | a code review (Codex) found three errors — the 31.25 kHz clock at low sample rates, FREEZE and gates resuming old states after a program change — all fixed. English interface, PROGRAM LIST, HOW TO USE, full UTILITY with MIDI banks A–D. The calibration tool showed the reverb DELAY arriving 8.9 ms late: fixed. HIGH moved to 5 kHz |
| **v0.8** | the nine EXTRA programs 91–99; SHIMMER was made stable for any reverb time (loop gain scaled by 1.9 / REV TIME) |
| **v0.9** | a synthesiser (Moog ladder filter) and a TR-808-style drum machine with sequencer were built into the rack… |
| **v0.10** | …and moved out to their own instrument, **Beat the Time**: SPX90II returns to being a pure audio processor |
| **v1.0** | FREEZE gains LOOP (with a click-free crossfade) and STOP; MIDI IN menu; full control from the Arturia MiniLab 3 with a live map; panel-only parameters no longer reach gen~; the PRESETS window; a second Codex review (two findings, both fixed and verified); all documentation in English |

Some lessons along the way:

- **The documents are better than the ear** — but only if they are read to the last component: the emphasis error lived for four versions until the plate forced a recalculation.
- **Measure what the manual defines.** The manual defines DELAY as the time to the first reflection; measuring the impulse response showed the reverb was 8.9 ms late.
- **Mark the guesses.** Every hypothesis is written down (manual, section 9) so that a real unit can confirm or correct it.
- **Keep the instrument focused.** The synthesiser and drum machine worked, but they made the rack something else; they became a separate instrument.

## 9. Playing it: MIDI and the Arturia MiniLab 3

The original only understood Program Change and notes. Version 1.0 adds a **MIDI IN** device menu and a complete map for the **Arturia MiniLab 3** (factory "Arturia" program, from Arturia's official MIDI table):

| Control | In the rack |
|---|---|
| knobs 1–8 | the parameters of the current program, in LCD order |
| faders 1–4 | INPUT · BALANCE · OUT LEVEL · VOLUME |
| main encoder | MEMORY ▲▼ · click = RECALL (with Shift: DATA ▲▼ · PARAMETER) |
| mod strip | the value on the LCD |
| pads 1–3 | PARAMETER · DATA ▼ · DATA ▲ |
| pads 4–7 | FREEZE: LOOP · STOP · PLAY · REC (they match the loop, stop, play and record icons on the MiniLab) |
| pad 8 | BYPASS |
| keys | BASE KEY, KEY TRACK, MIDI TRG |

The **MINILAB 3 MAP** window draws the controller and follows it live: knobs turn, faders move, pads light up and pressed keys turn yellow, while the last MIDI message and its effect are shown below.

![The MiniLab 3 map window](img/S3-minilab-map.png)

## 10. Presets: a piece, sound by sound

The memories copy the original: 60 numbered places, chosen by number from the front panel. For a concert something simpler was needed: the sounds of one piece, **in its order**, one press of the pedal each. That is the **PRESETS** window (card 4, PRESETS…).

![Memories and presets](img/D6-memories-and-presets.png)

A preset is a **snapshot of the whole sound** as it is heard at that moment: the program with all its parameters (also changes that were never stored in a memory), its name, BALANCE, OUT LVL, the memory it came from, the INPUT knob, BYPASS and FOOT TRIGGER. The list can be as long as the piece needs. It is written at once, at every change, to `spx90ii-presets.txt` next to the patch — one copy of that file per piece — and it never touches the memories.

![How to make the presets of a piece](img/D7-presets-step-by-step.png)

The same steps, in Max 8:

| | | |
|---|---|---|
| 1 | **POWER**, then **PRESETS…**: the window is empty | `NO PRESETS` |
| 2 | load a program — here REV 1 HALL — and press **SAVE NEW** | the LCD says `PRESET 1 SAVED` |
| 3 | the next sound, edited without STORE — PITCH CHANGE B with 1 PITCH = +7 — and **SAVE NEW** | `PRESET 2 SAVED` |
| 4 | FREEZE B and SHIMMER, **SAVE NEW** after each | `PRESET 4 / 4` |
| 5 | tick **FOOT SWITCH STEPS THE PRESETS**; each press of the pedal loads the next one | `PRESET 1/4`, `PRESET 2/4` … |

When preset 2 comes back, so does its +7: the edit lives in the preset. Writing errors are handled too: if the file cannot be written, the window says so and nothing changes (this was the first finding of the v1.0 code review).

To learn the steps without Max, `docs/interactive/presets-guide.html` simulates the rack and the window in a web browser, with a guided tour and sounds of the real engine; `media/video/SPX90II-presets-tutorial-16x9.mp4` shows each step with real screenshots.

![The PRESETS window](img/S4-presets.png)

## 11. Differences from the original

- **INPUT knob**: the user manual says "10 ≈ +10 dB", the specifications "Max Gain +12 dB"; the patch uses +12 dB.
- **FREEZE A with END before START**: the original plays backwards; the patch does not.
- **Small LCD differences** in spacing.
- **Ranges**: TRIGGER LEVEL of REVERB & GATE is 0–100 % in the manual, 1–100 in the patch; VIB DELAY 1–30,000 ms in the manual, 0–30,000 in the patch.
- **TRG MASK of ROM 25** reads as 60 or 80 ms in the scanned copy; the patch uses 60.
- **Memory**: the original DRAM words are 24 bits; gen~ stores floating point (more internal precision). The 16 bits are kept at input and output (with VINTAGE on).
- **Added on purpose**: CC64 as a foot switch, the LOOP and STOP of FREEZE, the MIDI IN menu, the MiniLab 3 map and the EXTRA programs.

## 12. What only a real unit can tell

The elements marked HYPOTHESIS (reverb, symphonic, compressor, the PLATE pattern, ER 2, LIVENESS), the order of the LPF101–103 filters, the aperture correction, the ballistics of the meter and the trigger levels in dB. The method is ready (`tools/calibration`): record an impulse, a sine sweep and a long saxophone note through each program of a real SPX90 II and compare them with the patch.

## 13. On stage: a…Chillida

The first use of SPX90II for Max in concert is the latest version of ***a…Chillida***, a piece by **Mercè Capdevila** for saxophone and electronics, performed by Morphosis Duo: the SPX90 II sounds the piece asks for now come from this patch. And the patch is free: anyone can take it, study it and make the music they want with it.

## 14. Credits, tools and licence

- **SPX90II for Max 1.0** — Joan Bagés Rubí, 2026 · [www.joanbages.com](https://www.joanbages.com)
- First used in the latest version of ***a…Chillida*** by Mercè Capdevila, for saxophone and electronics, with Morphosis Duo.
- Created from the model of the **Yamaha SPX90 II (1987)**. An independent, unofficial project: not affiliated with or endorsed by Yamaha or Arturia.
- Programmed with **Claude Code** (Anthropic) under the direction of the composer; independent code reviews with **ChatGPT Codex** (OpenAI) (`docs/codex-review.md`).
- Built with Max 8 (gen~ / GenExpr and JavaScript); verification tools in JavaScript (Node.js) and Python.
- Code: GPL-3.0-or-later. Documentation: CC BY-SA 4.0. Quoted fragments of Yamaha documents belong to their owners.
- See also: the illustrated guide (`docs/SPX90II-for-Max-guide.pdf`), the user manual (`docs/MANUAL.md`), the interactive presets guide (`docs/interactive/presets-guide.html`) and the plates (`docs/from-circuit-to-code/`).
