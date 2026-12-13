# SPX90II for Max — User Manual

**Yamaha SPX90 II (1987) — digital emulation for Max 8**
Version 1.0 · 2026 · Joan Bagés Rubí · [www.joanbages.com](https://www.joanbages.com)

The 30 factory programs, checked against the user manual and the service manuals, plus
9 EXTRA programs (91–99) that were never part of the SPX90 II (section 12).

Programmed with AI: **Claude Code** (Anthropic) wrote the code from Yamaha's documents and the composer's requests, **ChatGPT Codex** (OpenAI) reviewed it, and the composer listened and decided. How, and what went wrong, is told in `docs/process/THE-PROCESS.md` (section 2).

---

## 1. Files

The **SPX90II** folder is the rack on its own: a stand-alone instrument, not tied to any piece.

| File | What it is |
|---|---|
| `SPX90II.maxpat` | The rack: front panel, input, service and output. Opens in presentation mode. |
| `spx90ii_panel.js` | The front panel (jsui): keys, LCD, LEDs, level meter, memories, MIDI and MiniLab 3 map. |
| `spx90ii.gendsp` | The sound engine (gen~). |
| `spx90ii-memories.txt` | User memories 31–90 (section 4). Created on the first STORE. Memories 91–99 (EXTRA) are read-only and are not stored here. |
| `spx90ii-presets.txt` | Presets (section 14). Created by the first SAVE NEW. |
| `LICENSE.txt` | Licence (code GPL-3.0-or-later, documentation CC BY-SA 4.0) and a note of non-affiliation with Yamaha. |

The patch files must stay together in the same folder; the folder itself can be moved anywhere.
The source code of the engine is the codebox inside `spx90ii.gendsp` (double-click the gen~ to open it).

- **docs** — the illustrated guide (`SPX90II-for-Max-guide.pdf`), this manual, the interactive presets guide (`interactive/presets-guide.html`, opens in a web browser), the story of the project (`process/`), the plates *from circuit to code* and the code review of v1.0 made with ChatGPT Codex (`codex-review.md`).
- **media** — three videos (overview, short, presets tutorial), their script and the sound examples made by the engine.
- **tools** (development only, not part of the public repository) — `sim/` the engine simulator (`gensim.js`), `tests/` automatic checks (engine and presets), `calibration/` impulse-response measurement, `docs-build/` and `media/` the builders of the plates, diagrams and videos (`tools/README.md`).
- **docs/yamaha-sources-DO-NOT-DISTRIBUTE** — the Yamaha manuals and schematics (section 7). For personal use only: they must **not** be included when the project is published or shared.

## 2. Getting started

1. Open the patch (presentation mode; Cmd+Alt+E shows it in edit mode).
2. Choose the **INPUT** (card 1): MIC = microphone (audio input 1) or FILE = sound file (OPEN FILE…, PLAY, LOOP).
3. Press **POWER**. If Max's DSP was off, it is switched on. After the start-up silence (~1.8 s, like the MUTE relay of the original) the output opens and the boot memory is recalled. Switching off only mutes this rack (20 ms fade): Max's DSP keeps running and other open patches are not affected.
4. **OUTPUT LEVEL (dB)**: final gain after the rack (−70 to +12 dB). Meters L / R.

Max sample rate: 44.1 or 48 kHz (minimum 31.25 kHz). Below that the internal engine cannot run at 31.25 kHz and the console prints a warning "SPX90II: WARNING…".

**SERVICE** (settings the original does not have):
- **VINTAGE** — 16 bits + emphasis/de-emphasis (the colour of the 1987 converters).
- **Pitch window** — size of the pitch-shifter window, in samples at 31.25 kHz.

## 3. Front panel (as on the original)

| Control | Function |
|---|---|
| POWER | On/off (mutes only this rack). Switching off saves the memories and remembers the current program (the original remembers it too). |
| INPUT | Drag up/down. 8 = unity gain, 10 = +12 dB. Double-click = 8. |
| MEMORY ▲ ▼ | Choose a memory (1–99). The number blinks until you press RECALL. |
| RECALL | Recalls the chosen memory. If it is empty: "NO DATA". |
| PARAMETER | Next parameter. **DATA ▲ ▼** change the value (hold = fast repeat). |
| BALANCE | BALANCE (direct/effect, 0–100 %) → second press: OUT LVL. PARAMETER goes back to the parameters. |
| STORE | Stores into the chosen memory (31–90). 1–30 are ROM: "#1~#30 READ ONLY". |
| UTILITY | 1st press: EDIT TITLE (PARAMETER/BALANCE move the cursor, DATA changes the letter; then STORE to save the name). 2nd press: MIDI CONTROL — DATA chooses the bank (A–D) in use; MEMORY chooses the MIDI channel of that bank (OFF, 1–16, OMNI). LCD: `BANK:A  ch=    1`. 3rd press: MIDI PGM CHANGE — DATA chooses the Program Change number (1–128); MEMORY chooses the memory it recalls in the current bank. LCD: `PGM 12 = MEM  4`. 4th press: F.SW MEMORY RCL (foot-switch range; PARAMETER toggles first/last; if first > last the pedal runs through the range backwards). 5th press: back to normal mode, and everything is saved (banks and tables included). While UTILITY is on, MEMORY ▲▼ does not choose a memory (as on the original). Defaults of this emulation (the manual does not give them): bank A, channel OMNI, PGM n = MEM n. |
| FOOT TRIGGER | Off: the pedal steps to the next memory of the range. On: the pedal triggers the programs with a trigger (gates, freeze…). |
| BYPASS | Direct signal only (on the original it is an analogue relay). |

**Pedals.** MEMORY/TRIGGER jack on the front (click = press): space bar = next · `b` = previous · MIDI sustain pedal (CC64). BYPASS jack (click) = bypass pedal. If the pedal range has no stored memory: "RANGE: NO DATA".

**MIDI.** Program Change recalls the memory given by the table of the active bank (UTILITY, 3rd press), only on that bank's channel (OMNI = all, OFF = none). Notes = trigger / transposition (section 6). The PROGRAM LIST window recalls a memory directly. MIDI IN and the Arturia MiniLab 3: section 13.

## 4. User memories (`spx90ii-memories.txt`)

- The patch reads **one** file only: `spx90ii-memories.txt`, in the same folder as the patch. With another name or in another folder it is not found.
- It is loaded when the patch opens. If the patch is already open: RELOAD MEMORIES button.
- STORE, UTILITY and POWER (off) write to it: the whole file is rewritten.
- If it does not exist, the patch starts with memories 31–90 empty and creates it on the first STORE.
- To keep several sets of memories (one per piece), save them under another name in another folder and copy the one you need here as `spx90ii-memories.txt`.

Format — one line per memory (spaces in the name are written as `_`):

```
32, algo 1 name F1_HALL_2.0s rt 2.0 high 0.1 pd 127 hpf 0 lpf 8000 bal 100 lvl 100;
```

one line with the pedal range, the boot memory and the active MIDI bank:

```
0, first 32 last 41 boot 32 bank 0;
```

and four lines (−1 to −4 = banks A–D) with the channel (0 = OFF, 17 = OMNI) and the PGM table 1–128:

```
-1, ch 17 map 1 2 3 ... 90 90 90;
```

Algorithm numbers (`algo`) and the keys of the main parameters:

```
0 THRU · 1 REV (rt high pd hpf lpf) · 2 PITCH B and 3 PITCH C (p1 f1 d1 p2 f2 d2)
4 CHORUS (cfreq dm am) · 5 SYMPHONIC (sfreq sdepth) · 6 DELAY L,R · 7 STEREO ECHO
8 FLANGE · 9 PHASING · 10 TREMOLO · 11 PITCH A/D · 12 AUTO PAN · 13 PARAMETRIC EQ
14 EARLY REF · 15 REVERB & GATE · 16 ADR-NOISE GATE · 17 COMPRESSOR · 18 FREEZE A
19 TRIGGERED PAN · 20 DELAY VIBRATO · 21 FREEZE B · 22–29 EXTRA (section 12)
All: bal (BALANCE %) lvl (OUT LVL %).   hpf: 0 = THRU, 32…1000 Hz.   lpf: 1000…11000 Hz, 0 = THRU.
```

The safest way to make a new memory is to program it on the front panel and press STORE.

## 5. ROM 1–30 (all emulated)

```
 1-4 REV 1-4           5-6 EARLY REF. 1/2    7 DELAY L,R          8 STEREO ECHO
 9-10 STEREO FLANGE A/B                      11-12 CHORUS A/B     13 STEREO PHASING
14 TREMOLO            15 SYMPHONIC          16 GATE REVERB       17 REVERSE GATE
18 ADR-NOISE GATE     19 COMPRESSOR         20 REVERB & GATE     21-24 PITCH CHANGE A-D
25-26 FREEZE A/B      27 AUTO PAN           28 TRIGGERED PAN     29 DELAY VIBRATO
30 PARAMETRIC EQ
```

## 6. Programs with a trigger (16–20, 25–26, 28–29)

They are triggered:
- by the input level (TRG.LEVEL),
- by the pedal with the FOOT TRIGGER key on,
- by a MIDI note when MIDI TRG = ON (as on the original).

**FREEZE A/B**
- PARAMETER up to RECORD; DATA ▼ = REC READY. In MANUAL, DATA ▲ or the pedal start the recording (2 s). In AUTO the input level starts it. LCD: `TRIGGER!` / `. . .` / `OK`.
- PLAY: DATA ▲/▼, the pedal (with FOOT TRIGGER on) or — only in FREEZE B with BASE KEY — a MIDI note (transposes). According to the manual's specifications MIDI notes are accepted only in PITCH CHANGE A/D and FREEZE B: FREEZE A does not respond to MIDI.
- OVER DUB works like RECORD.
- **LOOP** (added, not on the original; just after PLAY): ON = the sample plays in a continuous loop (in FREEZE A, between START and END), with a 10 ms crossfade at the joint so that it does not click. While the loop plays, PLAY again (DATA ▲/▼ or the pedal) stops it. A MIDI note in FREEZE B restarts it transposed without stopping it.
- Parameter order: REC MODE → TRG.DLY → RECORD → OVER DUB → PLAY → LOOP → …
- Changing to any other program erases the sample (the delay memory is cleared). Between FREEZE A and FREEZE B the sample is kept.

**PITCH CHANGE A/D**: with BASE KEY, a MIDI note sets the transposition.

## 7. Sources (`docs/yamaha-sources-DO-NOT-DISTRIBUTE`)

All four are for personal use and are not redistributed.
- `yamaha_spx90_sm.pdf` (SPX90 service manual): specifications, block diagram and DSP signal flow, chips (YM3804 DSP, YM3807 modulation generator), program table, room-size diagram.
- `yamaha_spx90ii_multi-effect_processor_sm.pdf` (SPX90 II service manual): drawing of the front panel (basis of the interface), parts list (6 × MB81464 DRAM = 65,536 words = 2.1 s).
- `yamaha_spx90_r_sch.pdf` (analogue-section schematic): BYPASS is a relay that sends the direct input to the output (BALANCE is done inside the DSP); start-up MUTE relay; emphasis/de-emphasis networks; meter thresholds (0, −3, −6, −10, −15, −20, −30 dB).
- `Yamaha_SPX90II.pdf` (SPX90 II user manual): keys and utilities, description of each program, factory table of the II (pp. 24–25), early-reflection graph (p. 26), measured and applied directly.

The schematics do **not** contain the algorithms: they are microprograms inside Yamaha's chips and were never published. That is why the effects are reconstructions (section 9).

## 8. What is verified (user and service manuals)

31.25 kHz / 16 bits, effect band up to 12 kHz, mono input and stereo output, delay memory of 65,536 words (2.1 s), 30 ROM programs + 60 memories, names, ranges and factory values of the parameters, LCD texts, keys and utilities, BYPASS by relay, start-up silence, meter thresholds, times and levels of the early reflections (graph p. 26).

Emphasis and de-emphasis (v0.5), computed from the components of the schematic:
- emphasis IC111: R173 10k ‖ (R172 4.3k + C147 3.6 nF), Rf 10k → zero 3092 Hz, pole 10281 Hz, +10.4 dB in the treble
- de-emphasis IC104: R125 15k ‖ (R126 6.2k + C119 2.4 nF) / R141 5.6k → pole 3128 Hz, zero 10696 Hz, −10.7 dB (DC gain normalised to 0 dB)
- in gen~: bilinear transform with common prewarping at 8.5 kHz (error < 0.4 dB up to 12 kHz at 48 kHz). Active only with VINTAGE on.

## 9. What is a hypothesis (to be tuned by ear or by measuring a real unit)

- Anti-aliasing filters (modules LPF101/102/103): the real order is not on the schematic; a 4th-order Butterworth at 12 kHz is used.
- Aperture correction at the output (IC103): not emulated.
- Noise and saturation of the 1987 converters: not emulated.
- Reverb: Dattorro-type structure; the 4 REV presets use the same algorithm (Hall). Measured (v0.7): DELAY coincides with the first reflection, as the manual says; REV TIME is met at 1 kHz (REV 1: 2.62 s for 2.6 s; REV 3: 2.25 s for 2.4 s). HIGH is applied at 5 kHz (a judgement call: the manual does not give the frequency): REV 1 with HIGH 0.6 gives 0.73 between 4 kHz and 1 kHz (before: 0.87). Real tuning needs a real IR (`tools/calibration`).
- Pitch: two sawtooth read heads with crossfade (window adjustable in SERVICE).
- Chorus: 3 branches. Tremolo: the chorus with more modulation (the manual says so).
- Symphonic: 2 delays per channel with a triangular LFO.
- DELAY L,R shares a single 2 s line (because of the memory size); with a lot of feedback on both channels it saturates. STEREO ECHO: two 1 s lines.
- Flange, phasing, auto pan and EQ: classic structures with the parameters of the original.
- EARLY REF / GATE REVERB / REVERSE GATE: time = DELAY + 10 ms + ROOM SIZE × pattern (checked at size 1.0 and 4.0). Hypotheses: the PLATE pattern (the graph is too dense to read), ER2 = interleaved reflections at −3 dB, and the effect of LIVENESS other than 5.
- Gates, compressor, triggered pan, vibrato: linear envelopes following the manual.
- TRG.LEVEL 1–100 = −60 to 0 dBFS. Negative TRG.DLY = delay of the audio.
- TRIGGERED PAN: L/R BALANCE = how much signal stays in the centre.
- DELAY VIBRATO: depth 100 % = ±1.5 ms of modulated delay.
- Program change (v0.7): 10 ms output fade, reset of all states (gates, vibrato, FREEZE), delay memory cleared in silence (~1 ms) and 10 ms input fade. Between FREEZE A and B the sample is kept (the manual does not say).
- Meter: measures the input after the emphasis (with VINTAGE on), i.e. what reaches the A/D converter; the treble can read up to +10 dB more than without VINTAGE.
- FREEZE: automatic trigger at −24 dBFS ("nominal level" according to the manual; assumed value).
- Front-panel colours: from the drawing in the manual and the green border of the SPX90 II.

## 10. What remains to be verified

1. Listen to every program in Max with real sound, EXTRA 91–99 included. The patch opens in Max 8 without console errors; the sound of the EXTRA programs has only been checked in simulation (section 12).
2. Compare with a real unit: impulse (click) on REV 1–4, CHORUS, SYMPHONIC and PITCH; sine sweep (frequency response and emphasis); a long saxophone note (pitch artefacts); signals at known levels (to calibrate TRG.LEVEL).
3. Compare by ear with recordings made with a real SPX90 II.

## 11. Plates: from the analogue circuit to the algorithm

`docs/from-circuit-to-code`: 9 plates (00–08) that put each part of the schematic or of the manual next to the code of the patch that replaces it. The illustrated guide `docs/SPX90II-for-Max-guide.pdf` gathers them with the manual and the presets, and `docs/process/` tells the whole story of the project.

## 12. EXTRA programs 91–99 (v0.8) — not part of the SPX90 II

Digital effects added in this free version. They did not exist on the 1987 unit and are not part of it: they are an extension. They run inside the same engine (31.25 kHz clock, 16 bits, 2.1 s memory, BALANCE and OUT LVL). Like ROM 1–30 they are read-only: to keep a variant, edit it and STORE it in a memory 31–90. MIDI Program Change 91–99 recalls these programs (100–128 → 99 by default).

**91 REVERSE DELAY** (algo 22) — LENGTH 50–1000 ms · F.B.GAIN 0–99 % · HIGH
Two heads read the memory backwards, half a cycle apart, with a Hann window (click-free crossfade). Feedback sends the sound through the delay again.

**92 DYN FILTER** (algo 23) — TYPE LPF/BPF/HPF · FREQ · SENS ±100 % · RESONANCE · ATTACK · RELEASE
The idea of the Mu-Tron III (Musitronics, Mike Beigel, 1972): an envelope follower with its own attack and release moves the frequency of a state-variable filter (LP/BP/HP). Here the filter is a digital SVF with "trapezoidal" topology (Zavalishin, *The Art of VA Filter Design*). SENS ±100 % = up to ±5 octaves for 48 dB of input range (own criterion).

**93 FREQ SHIFT** (algo 24) — SHIFT ±2000 Hz · MODE UP/DOWN/L UP R DN · LFO FRQ · LFO DEP · F.B.GAIN
Single-sideband frequency shifter, the principle of the Bode Frequency Shifter (Harald Bode and Robert Moog, JAES 20(6), 1972): all frequencies move by the same number of Hz and the sound stops being harmonic. Hilbert transformer with two paths of 4 all-pass filters (coefficients by Olli Niemitalo). Measured in simulation: the unwanted sideband is at −44 dB (Bode and Moog's paper gives 40 dB for their unit).

**94 RING MOD** (algo 25) — MOD FRQ 1–5000 Hz · LFO FRQ · LFO DEPTH · KEY TRACK
Multiplication by a sine wave: the sum and difference frequencies come out. The R channel uses the quadrature sine (stereo width). With KEY TRACK = ON, a MIDI note sets MOD FRQ to the frequency of the note.

**95 SHIMMER** (algo 26) — REV TIME · HIGH · DELAY · HPF · LPF · PITCH ±12 · SHIMMER 0–100 %
The REV 1 reverb with a pitch shifter inside the feedback loop: the tail is transposed (one octave by default) and fed back into the reverb. This is the technique described by Valhalla DSP for the "shimmer" sound of Brian Eno and Daniel Lanois (a +1 octave shifter in a loop with a long reverb; the gain and equalisation of the loop control how it evolves). Eventide ShimmerVerb also puts the shifters in the loop. Own criterion: the loop gain is scaled by 1.9 / REV TIME, so that SHIMMER 100 % sits just at the stability limit for any REV TIME (a very long but bounded tail) and lower values die away. Measured: REV 6 s and SHIMMER 45 % dies out completely in about 9 s.

**96 GRAIN FREEZE** (algo 27) — REC MODE · TRG.DLY · RECORD · OVER DUB · SIZE · DENSITY · POSITION · SCATTER · PITCH · PITCH RND · SPREAD · BASE KEY
Records 2 s exactly like FREEZE A (REC READY, trigger, OVER DUB) and, once the sample is ready (OK), plays it as a continuous cloud of grains, without PLAY. Between FREEZE A, FREEZE B and GRAIN FREEZE the sample is kept.

**97 GRANULAR** (algo 28) — SIZE · DENSITY · SCATTER · PITCH · PITCH RND · SPREAD · F.B.GAIN · BASE KEY
Live granulation of the input: the grains are taken from the recent past (SCATTER = up to how many ms back).
96 and 97: asynchronous granular synthesis (Barry Truax, 1986–1988; Curtis Roads, *Microsound*): up to 16 simultaneous grains with a Hann window, random start, transposition per grain, random stereo position (SPREAD). With BASE KEY, a MIDI note sets PITCH.

**98 REVERSE IN** (algo 22) — preset of REVERSE DELAY: LENGTH 150 ms, F.B.GAIN 0, BALANCE 100 %
The microphone comes out reversed almost in real time, in 150 ms fragments (a delay of about 300 ms: a sound cannot be reversed before it has been heard).

**99 RESYNTH** (algo 29) — HARMONICS 1–16 · WAVE SINE/TRIANGLE/SQUARE/FM · TRANSPOSE ±24 · FM RATIO · FM INDEX · P.DELAY ±2000 ms · REVERB 0–100 % · REV TIME
Analyses the input and resynthesises it with oscillators:
- Fundamental: the YIN algorithm (de Cheveigné and Kawahara, JASA 111(4), 2002): difference function, cumulative-mean normalisation and a 0.15 threshold, with parabolic interpolation. Searches 61 Hz to 1950 Hz. Without pitch (noise, silence) the oscillators are silent.
- Harmonics: the amplitude of each k·f0 (k = 1–16, up to 6 kHz) with a single-point DFT (Goertzel's idea, 1958) over 512 samples with a Hann window.
- Decimation to 15.625 kHz with a 4th-order Butterworth low-pass at 6 kHz; the analysis is redone every 9.2 ms (latency about 40 ms).
- Synthesis: 16 oscillators. SINE; TRIANGLE with polyBLAMP (Esqueda, Välimäki and Bilbao, DAFx 2016); SQUARE with polyBLEP; FM in Chowning's manner (JAES 21(7), 1973), with the index reduced on the high partials so that the bandwidth (Carson's rule) stays below 14 kHz.
- P.DELAY: each partial comes out with a delay. Positive = the high partials arrive later; negative = the low ones arrive later (up to 2 s).
- REVERB: the synthesis goes through the REV 1 reverb (REV TIME; HIGH, DELAY, HPF and LPF fixed in the preset) so that it does not sound metallic; REVERB = proportion of reverberated sound.
- Measured in simulation: a 220 Hz sawtooth → f0 220.02 Hz and the amplitudes of the first 8 harmonics equal to those of the input (error < 1.5 %); 1500 Hz → 1508 Hz (error 0.6 %).

Tests (`tools/tests`): all in a sample-by-sample simulation of the codebox (`tools/sim/gensim.js`), not by ear. They still have to be heard in Max with real sound, and their default values tuned.

## 13. MIDI IN and the Arturia MiniLab 3 (v1.0)

**MIDI IN** (card 4) chooses the MIDI input device ("all" = every device). **REFRESH** reads the list again if you connect the keyboard while the patch is open. **MINILAB 3 MAP…** opens a window with a drawing of the MiniLab 3, what each control does (in yellow; the knob names change with the program) and the last MIDI message received, useful to check that everything arrives.

Defaults of the MiniLab 3's "Arturia" program (Arturia's official table); the CCs of the "DAW" program are accepted too.

| Control | What it does in the rack |
|---|---|
| KNOBS 1–8 | The parameters of the program, in the order of the LCD, skipping RECORD, OVER DUB and PLAY. The LCD jumps to the parameter you turn. Wide ranges (times, frequencies) follow a logarithmic curve. |
| FADERS | 1 INPUT · 2 BALANCE · 3 OUT LEVEL · 4 final VOLUME (−70…+12 dB). |
| MAIN ENCODER | turn = MEMORY ▲▼ · click = RECALL. Shift + turn = DATA ▲▼ · Shift + click = PARAMETER. |
| MOD STRIP | the value of the parameter on the LCD (or BALANCE / OUT LVL). |
| PITCH STRIP | not used. |
| PADS 1–3 | PARAMETER · DATA ▼ · DATA ▲. |
| PADS 4–7 | FREEZE A/B: LOOP on/off · STOP · PLAY · REC (1st press REC READY, 2nd press records now; in AUTO the sound starts the recording). REC also works in GRAIN FREEZE. |
| PAD 8 | BYPASS. |
| KEYS | as before: BASE KEY, KEY TRACK and MIDI TRG. |
| PEDAL (CC64) | memory pedal, trigger pedal with FOOT TRIGGER, or the next preset with FOOT SWITCH STEPS THE PRESETS (section 14). Any standard on/off sustain pedal plugged into the MiniLab. |

Pads: notes 36–43 on channel 10 (checked with a factory MiniLab 3: pad 1 sends note 36 on channel 10), or CC 102–109 if the MiniLab is set to send CCs.
The MINILAB 3 MAP window follows the keyboard: knobs and faders move, pads and the encoder light up and pressed keys are coloured (two octaves are drawn).
Changes made with the MiniLab stay in a memory only if you STORE.

## 14. Presets (PRESETS window)

A second way to keep sounds, parallel to the memories: a list of **presets**, as long as you want, in your own order, that you step through with one button or the foot switch. Open it with **PRESETS…** (card 4, next to MINILAB 3 MAP). The rack must be on (POWER).

![How to make the presets of a piece](process/img/D7-presets-step-by-step.png)

**Step by step — the presets of a piece**

1. **POWER** on, then **PRESETS…**. The window says `NO PRESETS`.
2. Make the first sound: MEMORY ▲▼ + RECALL (or the PROGRAM LIST), then PARAMETER and DATA ▲▼ as you like, INPUT and BALANCE too. There is no need to STORE it in a memory.
3. **SAVE NEW**. The LCD says `PRESET 1 SAVED`; the window shows `PRESET 1 / 1` with the name and the memory it came from.
4. Make the next sound and **SAVE NEW** again: PRESET 2, 3, 4 … in the order of the piece.
5. Check them with **◀ PREV**, **NEXT ▶** or **GO TO**. Correct the order with **MOVE ▲▼**, a sound with **OVERWRITE** (after loading the preset and changing it), or remove one with **DELETE**.
6. For the concert, tick **FOOT SWITCH STEPS THE PRESETS**. Each press of the pedal loads the next preset (after the last one comes the first); `B` on the computer keyboard goes back. The LCD shows `PRESET 2/4` and then the program.
7. The list is already saved, in `spx90ii-presets.txt`. For another piece, copy that file somewhere with a new name; to use it again, bring it back next to the patch as `spx90ii-presets.txt` and press RELOAD MEMORIES (or reopen the patch).

Practise without Max: open `docs/interactive/presets-guide.html` in a web browser (a simulated rack and PRESETS window with a guided tour and sounds of the real engine). The tutorial video `media/video/SPX90II-presets-tutorial-16x9.mp4` shows each step with real screenshots.

**The buttons**

- **SAVE NEW** — adds the sound you hear now at the end of the list. A preset keeps everything: the program with all its parameters (also changes you have not stored in a memory), its name, BALANCE, OUT LVL, the memory number it came from, the INPUT knob, BYPASS and FOOT TRIGGER. VOLUME is not part of a preset.
- **OVERWRITE** — replaces the selected preset with the sound you hear now.
- **◀ PREV / NEXT ▶** — load the previous / next preset. After the last one comes the first. The LCD shows `PRESET 3/7` with the name.
- **GO TO** — the list: choose a preset to load it.
- **MOVE ▲ / MOVE ▼** — change the position of the selected preset.
- **DELETE** — removes the selected preset (the sound you hear does not change). **CLEAR ALL** — removes all presets; press it twice within 3 seconds.
- **FOOT SWITCH STEPS THE PRESETS** — when it is on, the foot switch goes to the next preset instead of the next memory: the sustain pedal of the MiniLab (CC64), the space bar or a click on the MEMORY/TRIGGER jack = NEXT, `B` = PREV. In this mode FOOT TRIGGER is ignored by the pedal.

Presets are independent of the memories: changing or deleting a memory later does not change a preset, and presets never write to the memories.

**File.** `spx90ii-presets.txt`, next to the patch. It is created by the first SAVE NEW and rewritten at every change (if it cannot be written — for example a read-only folder, or a patch that was never saved — the window says so and the change is undone, so the list on screen is always the list in the file); RELOAD MEMORIES reads it again. The first line keeps the selected preset and the pedal mode; then one line per preset (`<n>, mem <m> knob <k> byp <0/1> ftrg <0/1> algo <a> name <name> <parameters> bal <b> lvl <l>;`). To keep one list per piece, copy the file with another name and bring it back as `spx90ii-presets.txt` when you need it.

## 15. History

- **v0.4** — the 30 programs checked against the user manual.
- **v0.5** — emphasis and de-emphasis recalculated with the values of the schematic (before: a wrong estimate of 4420/10300 Hz, +7.3 dB).
- **v0.6** — stand-alone rack: the manual adapted to this folder; POWER no longer stops Max's DSP (it only mutes the rack, with the 1.8 s MUTE relay at power-up); version unified in every file.
- **v0.7** — clean program change: FREEZE, gates and vibrato are reset and the delay memory is cleared (before, FREEZE could play overwritten memory and the new program could let remains of the previous one be heard). Front panel: real jsui size in presentation mode too (`mgraphics.size`). Console warning if the sample rate is below 31.25 kHz. The gen~ codebox becomes the reference source code (`gen_code.py` is not kept). Free-release package: licence file and Yamaha sources kept apart. Interface in English and a new presentation layout: the rack as on the original and, below it, four cards (INPUT, OUTPUT, SERVICE, PEDAL · MIDI · MEMORIES) and the step-by-step instructions (HOW TO USE). PROGRAM LIST… button (card 4): a window with the 30 factory programs, their type and a description; clicking a number loads it into the rack. HOW TO USE… opens its own window. UTILITY complete as on the original (manual pp. 8–9): EDIT TITLE → MIDI CONTROL (banks A–D and channel) → MIDI PGM CHANGE (PGM 1–128 → MEM 1–90) → F.SW MEMORY RCL, with the LCD texts of the manual; MIDI Program Change respects the bank's channel. Reverbs: DELAY is now the time to the first reflection, as the manual says (before it arrived 8.9 ms late); HIGH has more effect: it is applied at 5 kHz. New calibration tool (`tools/calibration`).
- **v0.8** — EXTRA programs 91–99 (section 12), which are not part of the SPX90 II: REVERSE DELAY, DYN FILTER, FREQ SHIFT, RING MOD, SHIMMER, GRAIN FREEZE, GRANULAR, REVERSE IN and RESYNTH (gen~ algorithms 22–29). The front panel counts memories up to 99 (91–99 read-only); MIDI PGM CHANGE and the pedal range reach 99 too. PROGRAM LIST gains an EXTRA PROGRAMS 91–99 section.
- **v0.9** — 3-way input (MIC, FILE, SYNTH) and a SYNTH card: a 16-voice synthesiser (additive, triangle, square or FM) played from on-screen keys or a MIDI keyboard, with PARTIALS (partial index) and DISTORT (spectral distortion index).
  **v0.9b** — the synthesiser gains a Moog ladder filter, filter contour, glide and 16 voices; a controller map for the Arturia MiniLab 3 with LEARN; a DRUMS · SEQUENCER window (synthesised TR-808-style drum machine, 10 patterns, a 4/8/16-bar synth sequence, memories U1–U16).
- **v0.10** — the synthesiser and the drum machine with its sequencer leave this patch and become a patch of their own, **Beat the Time** (folder `Computer-Music/BeatTheTime`). SPX90II is again only the audio processor: MIC or FILE input, the 30 programs and EXTRA 91–99.
- **v1.0** — version 1.0 (2026), Joan Bagés Rubí: first released version of the processor, with the 30 factory programs and EXTRA 91–99. Also in 1.0: LOOP parameter in FREEZE A/B (continuous loop); the LCD no longer shows OK on OVER DUB when the recording was made with RECORD; STOP command for FREEZE; MIDI IN menu, control from the Arturia MiniLab 3 and the MINILAB 3 MAP window (a live drawing of the controller); panel-only parameters (BASE KEY, KEY TRACK, MIDI TRG) are no longer sent to gen~; folder and documentation in English.

- **v1.0, presets and review** — PRESETS window (section 14): an unlimited list of snapshots of the whole sound, parallel to the memories, stepped with PREV / NEXT or the foot switch, in `spx90ii-presets.txt`. A second code review with ChatGPT Codex (OpenAI) (`docs/codex-review.md`) found two problems, both fixed and verified: preset changes are undone if the file cannot be written; the calibration tool scales integer WAV files correctly. Folder cleaned: one simulator (`tools/sim`), the tests together (`tools/tests`), the historical generator and the v0.5 dossier removed, a new illustrated guide (PDF), an interactive presets guide and three new videos.

- **v1.0, how it was made** — the documentation and the videos now tell how the project was programmed with AI: Claude Code (Anthropic) wrote the code from Yamaha's documents and the composer's requests, ChatGPT Codex (OpenAI) reviewed it (`docs/process/THE-PROCESS.md`, section 2, and the diagram `D8-how-it-was-made-with-AI.png`). The credit line of the patch says so too. The videos gain a window where the composer speaks, with English subtitles (`media/video/SCRIPT.md`).
