# Code review — SPX90II for Max 1.0

Static review of `SPX90II.maxpat` (including `p minilab3`, `p presets`, the program list and how-to windows), `spx90ii_panel.js`, the GenExpr codebox embedded in `spx90ii.gendsp`, and the Node.js and Python scripts under `tools/`. Findings below are limited to reproducible issues visible in the reviewed code. GenExpr references use codebox-internal line numbers; the codebox is physically stored on line 62 of `spx90ii.gendsp`.

## Findings

### 1. Preset file write failures are reported as successful mutations

- **File and line:** `spx90ii_panel.js:796–797`, `:810`, `:817`, `:823–824`
- **Severity:** medium
- **Problem:** `pdel`, `pclear`, `pMove`, and `pfoot` mutate the in-memory preset list or pedal mode, call `savePresets()`, and then unconditionally replace its failure status with a success message. `savePresets()` returns `0` and reports a write error when the patch folder is unavailable or the preset file cannot be opened for writing, but these callers ignore that return value.
- **Failure scenario:** with presets loaded and the folder made read-only (or the preset file otherwise unwritable), deleting or moving a preset, clearing the list, or changing pedal mode changes the current session but does not update `spx90ii-presets.txt`. The window then says the operation succeeded. On reopening the patch, the old list/order/mode returns, potentially after the user believes presets were deleted or reordered.
- **Suggested fix:** check the return value before showing a success message. On failure, restore the previous in-memory state or clearly report that the change is temporary and was not saved. Apply the same handling to each of these four callers.

### 2. Extremely quiet integer WAV files can be treated as unscaled sample counts

- **File and line:** `tools/calibration/analyze.py:31–34`
- **Severity:** low
- **Problem:** the input is converted to `float64` before testing `x.dtype.kind == "i"`, so that condition can never identify an integer WAV. Integer files are only normalized when their largest absolute sample exceeds `2`. Integer recordings whose peak is 1 or 2 therefore remain at integer-count magnitude, while the rest of the analysis assumes normalized floating point audio.
- **Failure scenario:** a quiet 16-bit integer recording containing samples around ±1 or ±2 is analyzed as if those values were full-scale amplitude. First-arrival thresholding and reported spectra/decay comparisons then operate on the wrong scale and may return misleading or empty measurements.
- **Suggested fix:** record the original dtype before conversion and scale integer PCM using its full-scale range (or normalize consistently after conversion), rather than using a post-conversion dtype check and a peak threshold of `2`.

## Areas checked with no confirmed error

- **Max patch structure and patch cords:** recursively checked all cords in the main patch and the four nested windows against the declared box IDs and inlet/outlet counts. No missing endpoints or out-of-range indices found.
- **Send/receive wiring:** all literal patch sends have matching receives; the receives without a literal patch send are driven by expected external MIDI/volume sources or `messnamed` calls from the JS.
- **Panel JavaScript compatibility:** no post-ES5 syntax or APIs were found in `spx90ii_panel.js`; the reviewed code uses ES5-style declarations and functions.
- **Memory file parsing and naming:** the `name` token is encoded as one underscore-separated token and decoded back to spaces. The shipped empty `spx90ii-presets.txt` is accepted as an empty preset list; a missing file is handled without a read attempt succeeding. An unsaved patch has no directory path and the save routines refuse to write, rather than silently targeting another folder.
- **Preset command paths:** `psave`, `pover`, `pgo`, `pnext`, `pprev`, `pdel`, `pclear`, `pup`, `pdown`, and `pfoot` are connected to the JS handlers. Successful preset recall sends the snapshot parameters and restores the stored input, bypass, and foot-trigger values. The persistence failure reporting described in finding 1 is the confirmed exception.
- **MIDI and MiniLab 3:** notein pitch/velocity/channel are packed in the expected order; Program Change includes a channel and is filtered by the selected bank’s configured channel. CC64 is handled by the dedicated footswitch path. The MiniLab note-pad channel/note and CC mappings have corresponding handlers; no concrete wrong connection or index was found.
- **GenExpr memory addressing:** inspected the `mem(65536)` reads and writes, including interpolated reads, circular buffers, freeze capture/playback, and granular reads. Addresses are wrapped or bounded before access; no out-of-range access was confirmed.
- **Freeze record, loop, and stop:** record-ready, record/overdub completion, playback and stop commands have explicit state transitions. Playback loop termination and loop crossfade are bounded by the configured start/end range. Program changes reset the relevant freeze playback state; transitions between FREEZE A/B preserve the capture intentionally.
- **State resets and numeric stability:** gate and vibrato envelope counters reset on algorithm changes. Parameter-dependent divisors inspected are bounded or guarded; no reproducible division-by-zero or NaN path was confirmed within the exposed parameter ranges.
- **Other scripts in `tools/`:** reviewed the Node.js render/simulation scripts and the remaining Python analysis/build scripts statically. No additional concrete logic or file-handling defect was confirmed.

## Review limits

This was a static code review; Max runtime behavior, audio output, and actual MIDI hardware behavior were not exercised. The checks above describe what could be verified directly from the source and patch JSON.

## Verification of the fixes

- **Preset write failure handling — fixed** (`spx90ii_panel.js:683–688, 784–842`). `pKeep()` snapshots the list/current index/pedal mode; `pCommit()` restores them if `savePresets()` fails and reports that nothing changed. The relevant mutators return immediately on failure. `tools/tests/test_presets.js` passed with `node tools/tests/test_presets.js spx90ii_panel.js` (`ok 23 bad 0`), including read-only-file checks.
- **Integer PCM scaling — fixed** (`tools/calibration/analyze.py:30–42`). The loader captures the original dtype before conversion, scales signed integer PCM by its full-scale range, centres unsigned 8-bit PCM, then normalises the peak.
- **New problems:** none confirmed in the changed code. The test’s default path is project-relative (`tools/tests/test_presets.js:2`), and `node tools/tests/test_presets.js` passes (`ok 23 bad 0`).
