# The three videos — script

**SPX90II for Max: how the Yamaha SPX90 II (1987) was rebuilt with artificial intelligence, and how to play it.** Every sound in the videos is made by the real engine of the patch (`tools/media/render_v2.js`). The pictures are real Max 8 screenshots, the diagrams and plates of `docs/`, and animations computed from the same audio. Joan Bagés Rubí appears in a window in a corner of the frame. He says five lines in English, with English subtitles, and the music goes down while he speaks.

| Video | Format | Length |
|---|---|---|
| `SPX90II-for-Max-16x9.mp4` | 1920×1080 | 4:23.1 |
| `SPX90II-for-Max-9x16-short.mp4` | 1080×1920 (mobile) | 1:16.9 |
| `SPX90II-presets-tutorial-16x9.mp4` | 1920×1080 | 1:48.1 |

## The five lines

1. "This is a Yamaha SPX90 II, from 1987. I rebuilt it with artificial intelligence."
2. "I'm Joan Bagés Rubí, a composer. I wanted to know: can AI read an old circuit and turn it into a new instrument?"
3. "I gave Claude Code the original manuals and the schematic. It read every component and turned it into a formula."
4. "It's free and open: the code, the documents and these videos."
5. "I use it in the latest version of a…Chillida, by Mercè Capdevila. Now it's yours: make your own music."

## Main video — the story of the AI rebuild

| Time | Scene | Joan |
|---|---|---|
| 0:00.0 | 1987 — the Yamaha SPX90 II | **1** |
| 0:11.2 | Can AI read a circuit from 1987…? | **2** |
| 0:22.5 | Claude Code reads the schematic… and writes the code | **3** |
| 0:35.2 | …to a formula: emphasis and de-emphasis curves | |
| 0:46.2 | 31,250 samples per second | |
| 0:56.2 | 65,536 words of memory = 2.1 s | |
| 1:04.2 | How we worked: Joan · Claude Code · ChatGPT Codex | |
| 1:15.2 | What came out of it: 319 · 2,509 · 1,158 · 5 | |
| 1:23.2 | The AI made mistakes too | |
| 1:32.2 | The signal flow | |
| 1:45.2 | Eight sounds | |
| 1:49.2 | REV 1 HALL | |
| 1:57.2 | STEREO ECHO | |
| 2:05.2 | CHORUS A | |
| 2:12.7 | PITCH CHANGE B | |
| 2:20.2 | FREEZE B | |
| 2:31.2 | SHIMMER | |
| 2:40.2 | GRANULAR | |
| 2:48.7 | RESYNTH | |
| 2:56.2 | PRESETS | |
| 3:01.2 | Make a sound, press SAVE NEW | |
| 3:07.2 | Change the next sound, SAVE NEW again | |
| 3:13.2 | Your piece, sound by sound | |
| 3:19.7 | Tick FOOT SWITCH STEPS THE PRESETS | |
| 3:24.7 | On stage: press the pedal | |
| 3:36.7 | One file per piece | |
| 3:41.7 | Play it from a MIDI controller | |
| 3:49.7 | A tool, not a composer | |
| 3:56.7 | Free and open | **4** |
| 4:02.7 | On stage: a…Chillida | **5** |
| 4:16.1 | End card | |

## Short (9:16)

| Time | Scene | Joan |
|---|---|---|
| 0:00.0 | 1987 | **1** |
| 0:11.1 | How we worked | **3** |
| 0:24.0 | FREEZE B | |
| 0:33.0 | PITCH CHANGE B | |
| 0:40.5 | SHIMMER | |
| 0:48.0 | PRESETS | |
| 0:52.0 | On stage: press the pedal | |
| 1:02.0 | Free for everyone | **5** |
| 1:11.9 | End card | |

## Presets tutorial

| Time | Scene | Joan |
|---|---|---|
| 0:00.0 | How to make presets | **1** |
| 0:11.1 | 1 · Switch the rack on, open PRESETS… | |
| 0:18.1 | 1 · The window is empty | |
| 0:24.1 | 2 · Load the first sound | |
| 0:32.1 | 3 · Press SAVE NEW | |
| 0:40.1 | 3 · The LCD confirms it | |
| 0:45.1 | 4 · Next sound: change it, SAVE NEW | |
| 0:54.1 | 4 · …as many as the piece needs | |
| 1:02.1 | 5 · Check and correct | |
| 1:10.1 | 6 · Tick FOOT SWITCH STEPS THE PRESETS | |
| 1:17.1 | 6 · On stage: press the pedal | |
| 1:29.1 | 6 · Every detail comes back | |
| 1:36.1 | 7 · Keep it | **4** |
| 1:43.1 | End card | |

## How they are made

With the development tools in `tools/media/` (not part of the public repository): `render_v2.js` renders the sounds, and `cut_clips.py` cuts Joan's recording into the five lines (background removed, voice cleaned). `align_lines.py` times the subtitles, and `make_v2.py main|short|tutorial` draws, mixes and encodes each video (see `tools/media/README.md`). Loudness: each video −16 LUFS, peaks at −1 dBFS.
