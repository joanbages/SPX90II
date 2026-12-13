# SPX90II for Max

**A research application: the digital re-implementation of an original 1980s effects unit — the Yamaha SPX90 II (1987) — for Max 8, improved, with more effects, new controllers and a preset system for live performance. Programmed with artificial intelligence: Claude Code wrote it, ChatGPT Codex reviewed it, a composer decided.**

Version 1.0 · 2026 · by **Joan Bagés Rubí** · [www.joanbages.com](https://www.joanbages.com) · free and open (GPL-3.0)

![SPX90II for Max](docs/process/img/S1-rack.png)

SPX90II for Max rebuilds the Yamaha SPX90 II multi-effects processor in Max 8, **document by document**: the user manual, the service manuals and the analogue schematic were translated into code — every component becomes a formula, every table a list of values — and everything Yamaha never published (the microprograms inside the DSP chip) is clearly marked as a reconstruction. Then the rack was taken further: nine new effects, a looping FREEZE, MIDI control and a list of presets to play a piece sound by sound.

## Made with AI

![How it was made: one composer and two AI programmers](docs/process/img/D8-how-it-was-made-with-AI.png)

This project is also an experiment in **programming musical applications with AI**. Can an AI read the manuals and the analogue schematic of a 1987 machine and turn them into a new instrument — with a composer in charge?

- **Claude Code** (Anthropic) read Yamaha's documents, turned every component into a formula, wrote the gen~ engine, the JavaScript front panel and the patch, built the simulator and the tests, tried the patch in Max 8, and wrote the documentation and the videos.
- **ChatGPT Codex** (OpenAI) reviewed the whole code independently, twice, and found five errors — all fixed, and the fixes checked by Codex.
- **Joan Bagés Rubí**, composer, chose the sources, asked for every step, listened to every version and decided what stays.

The AI made mistakes too: an estimated emphasis filter, a clock that failed at low sample rates, a preset file that could fail silently. Each one was caught by a check the AI did not control — the documents, a simulator, measurements, a second AI, and the ears. The whole story, with what stays human, is in [`docs/process/THE-PROCESS.md`](docs/process/THE-PROCESS.md#2-made-with-ai-one-composer-and-two-ai-programmers).

## What it does

- **The 30 factory programs of 1987** — reverbs, early reflections, delays, echo, flanger, chorus, phasing, tremolo, symphonic, four pitch shifters, gates, compressor, 2-second FREEZE sampler, pans, delay vibrato, parametric EQ — with the original names, parameters, ranges and factory values.
- **The 1987 engine**: 31.25 kHz internal clock, 16-bit converters with the emphasis / de-emphasis computed from the schematic, one shared delay memory of 65,536 words (2.1 s), as in the original.
- **The front panel you play**: LCD, LEDs, keys, memories 31–90, UTILITY with MIDI banks, foot switch, start-up mute — as described in the manual.
- **9 EXTRA programs (91–99)** that the SPX90 II never had: REVERSE DELAY, DYN FILTER, FREQ SHIFT, RING MOD, SHIMMER, GRAIN FREEZE, GRANULAR, REVERSE IN and RESYNTH (YIN pitch detection + 16 oscillators).
- **FREEZE LOOP and STOP**, a **MIDI IN** device menu, and full control from the **Arturia MiniLab 3** with a live map window.
- **PRESETS** — a list of sounds in the order of your piece, as long as you want, stepped with one button or the foot switch (below).

## Requirements

- **Max 8** (Cycling '74). Max's sample rate 44.1 or 48 kHz (at least 31.25 kHz).
- A microphone or a sound file as input. Optional: a MIDI keyboard, an Arturia MiniLab 3, a sustain pedal (any standard on/off pedal plugged into the MiniLab).

## Quick start

1. Download this repository (**Code → Download ZIP**) and unzip it, or `git clone https://github.com/joanbages/SPX90II.git`. Open `SPX90II.maxpat` in Max 8 (it opens in presentation mode).
2. Card 1 **INPUT**: choose MIC (audio input 1) or FILE (OPEN FILE…, PLAY).
3. Press **POWER** on the rack. After 1.8 s of start-up silence it plays.
4. **MEMORY ▲▼** to choose a program, **RECALL** to load it, **PARAMETER** and **DATA ▲▼** to edit.
5. **PROGRAM LIST…** shows every program; **HOW TO USE…** explains the rack step by step; **MINILAB 3 MAP…** shows the controller map; **PRESETS…** keeps your list of sounds.

## Presets in one minute

![How to make the presets of a piece](docs/process/img/D7-presets-step-by-step.png)

1. **POWER** on, then **PRESETS…** (card 4).
2. Load a program and change it as you like (no STORE needed). Press **SAVE NEW**: it becomes **PRESET 1**.
3. Next sound, **SAVE NEW** again: PRESET 2, 3, 4 … in the order of the piece.
4. Listen with **◀ PREV · NEXT ▶ · GO TO**; reorder with **MOVE ▲▼**; fix with **OVERWRITE** or **DELETE**.
5. On stage: tick **FOOT SWITCH STEPS THE PRESETS** — every press of the pedal (or the space bar) loads the next preset.
6. Everything is saved at once in `spx90ii-presets.txt`, next to the patch: keep one copy per piece.

A preset is a snapshot of the whole sound — the program with all its parameters, BALANCE, OUT LVL, the INPUT knob, BYPASS and FOOT TRIGGER. Presets never touch the memories. Practise first, without Max: open [`docs/interactive/presets-guide.html`](docs/interactive/presets-guide.html) in a web browser — a simulated rack with a guided tour — or watch the tutorial video in `media/video/`.

## Documentation

| | |
|---|---|
| [`docs/SPX90II-for-Max-guide.pdf`](docs/SPX90II-for-Max-guide.pdf) | the complete illustrated guide (PDF): the rack, the presets step by step, the process, the plates |
| [`docs/MANUAL.md`](docs/MANUAL.md) | user manual: every key, program, memory and preset file, MIDI, MiniLab 3, what is verified and what is a hypothesis, history |
| [`docs/interactive/presets-guide.html`](docs/interactive/presets-guide.html) | practise the presets in a browser: a simulated rack, sounds of the real engine, a guided tour |
| [`docs/process/THE-PROCESS.md`](docs/process/THE-PROCESS.md) | the story of the project, with diagrams: why, how it was made with AI, the method, the architecture, version by version |
| [`docs/from-circuit-to-code/`](docs/from-circuit-to-code/) | 9 plates that put each block of Yamaha's schematic next to the code that replaces it |
| [`docs/codex-review.md`](docs/codex-review.md) | the code review of version 1.0 by ChatGPT Codex (OpenAI) and the verification of its fixes |
| [`media/`](media/) | three videos (the story of the AI rebuild 16:9, short 9:16, presets tutorial), their script, and the sound examples made by the engine |

## Files

```
SPX90II.maxpat          the rack (Max patch)
spx90ii.gendsp          the sound engine (gen~ / GenExpr)
spx90ii_panel.js        the front panel (jsui JavaScript)
spx90ii-memories.txt    user memories 31–90
spx90ii-presets.txt     presets (created by the first SAVE NEW)
docs/                   guide (PDF), manual, interactive presets guide, process, plates, code review
media/                  videos, script, sound examples
LICENSE.txt · COPYING   licences
```

Keep the three main files together in one folder.

This repository holds what is needed to play the instrument, and its documentation. The development tools that the documents mention (`tools/`: the engine simulator, the tests, the impulse-response calibration and the builders of the plates, diagrams and videos) are not part of it.

## On stage

SPX90II for Max is the electronics of the latest version of ***a…Chillida***, a piece by **Mercè Capdevila** for saxophone and electronics, performed by Morphosis Duo — its first use in concert. The patch is now free for everyone, to make whatever music each of us wants.

## Credits

- **SPX90II for Max 1.0** — Joan Bagés Rubí, 2026 · [www.joanbages.com](https://www.joanbages.com)
- Created from the model of the **Yamaha SPX90 II (1987)**.
- Programmed with **Claude Code** (Anthropic) under the direction of the composer; independent code reviews with **ChatGPT Codex** (OpenAI).

## Licence

Code: **GPL-3.0-or-later** (see `COPYING`). Documentation, images and videos: **CC BY-SA 4.0**. See `LICENSE.txt`.

This is an independent, unofficial project. It is not affiliated with, endorsed or sponsored by Yamaha Corporation or Arturia. "Yamaha", "SPX90", "Arturia" and "MiniLab" are trademarks of their respective owners, mentioned only to identify the emulated unit and the supported controller. Quoted fragments of Yamaha documents in the plates belong to their owners; the Yamaha manuals themselves are not distributed with this project.
