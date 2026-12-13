# Sound examples

Every processed file here was made by the **real SPX90II engine**: the gen~ code of `spx90ii.gendsp`, run sample by sample at 48 kHz by `tools/sim/gensim.js` (no Max needed), with VINTAGE on. The inputs are synthetic — a soft mallet line and a saxophone-like phrase — not recordings. All files are at the same loudness (−18 LUFS) so that they can be compared; they are the sounds of the videos.

| File | Program | Input | Settings |
|---|---|---|---|
| 00-dry-mallet | — | mallet | the input, dry |
| 00-dry-saxophone | — | saxophone | the input, dry |
| 01-REV-1-HALL | ROM 1 REV 1 HALL | mallet | REV TIME 3.4 s, HIGH 0.7, DELAY 35 ms, BALANCE 72 % |
| 02-STEREO-ECHO | ROM 8 STEREO ECHO | mallet | L 375 ms / 55 %, R 562 ms / 50 %, BALANCE 60 % |
| 03-CHORUS-A | ROM 11 CHORUS A | saxophone (long notes) | MOD FRQ 0.8 Hz, DM 75 %, AM 25 %, BALANCE 60 % |
| 04-PITCH-CHANGE-B-harmony | ROM 22 PITCH CHANGE B | saxophone | +7 and −5 semitones (a fifth above, a fourth below), BALANCE 60 % |
| 05-FREEZE-B-loop | ROM 26 FREEZE B | mallet | 2 s recorded (MANUAL), LOOP ON, played at 0, +7, +12, +5, 0, −5, +7, +12 semitones |
| 06-SHIMMER | EXTRA 95 SHIMMER | saxophone | REV TIME 6 s, +12 semitones, SHIMMER 55 %, BALANCE 60 % |
| 07-GRANULAR | EXTRA 97 GRANULAR | saxophone | size 70 ms, density 30/s, scatter 700 ms, spread 85 %, feedback 25 % |
| 08-RESYNTH-FM | EXTRA 99 RESYNTH | saxophone | 10 harmonics, WAVE FM (ratio 2, index 2.5), REVERB 30 % |
| 09-FREQ-SHIFT | EXTRA 93 FREQ SHIFT | mallet | 7 Hz, L up / R down, feedback 45 % |

They were rendered with the development tool `tools/media/render_v2.js` (not part of the public repository).
