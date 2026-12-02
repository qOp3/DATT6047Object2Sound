# Drumstick stereo delay (Max + Daisy)

Open `final patch.maxpat` in Max with Gen and Oopsy installed. Keep `mydef.json` beside the patch. This folder follows the same layout as `Daisy_Instrument_Source`.

## Files

- `final patch.maxpat`: Max test patch. It has file or mic input, the stereo delay gen~ (built from gen~ objects, no codebox), motion test controls, wet/dry mix, scope, spectrum and stereo recording.
- `mydef.json`: Daisy Seed target, MPU-6050 reader and piezo input conditioning. This is the same file as in `Daisy_Instrument_Source`.
- `final_20patch.cpp`, `final_20patch.h`, `final_20patch.json`: exported Gen DSP and graph representation, produced by Oopsy from `final patch.maxpat`. Oopsy names the export after the patcher, and the space in "final patch" becomes `_20`. These are not a complete standalone firmware project; Oopsy supplies the hardware wrapper and build system.
- `gen_dsp/`: Gen export runtime dependencies, with original licensing notices.
- `diagnostics/`: ESP32 MPU-6050 test sketch and USB serial monitor (optional tools, not Daisy firmware).

## Patch signal flow

1. Input: `sfplay~` (audio file) or `ezadc~` (mic / contact mic), chosen with the menu and `selector~`.
2. gen~ stereo delay: one input, two delay lines.
   - Left echo time = `tilt_pitch * 500 + 50` ms (50–550 ms).
   - Right echo time = 1.5 x the left time.
   - Each delay feeds back through a one-pole low-pass (`mix` + `history`) whose cutoff is `tone`. Feedback amount = `tilt_roll * 0.7`.
   - Each output goes through `clip -1 1`.
3. Mix: WET = gen~ left and right; DRY = the selected input without processing. Each channel then goes through `+~` and `clip~ -0.88 0.88`.
4. Output: `ezdac~`, `scope~`, `spectroscope~` and `sfrecord~ 2`.

## Parameters

| Parameter | Range | Effect |
| --- | --- | --- |
| `tilt_pitch` | 0–1 (default 0.5) | Delay time: 50–550 ms left, 75–825 ms right |
| `tilt_roll` | 0–1 (default 0.5) | Feedback: 0–0.7 |
| `tone` | 200–12000 Hz (default 4000) | Cutoff of the low-pass in the feedback path |

In Max, the on-screen number boxes send these parameters. On the Daisy, `mydef.json` maps `tilt_pitch` and `tilt_roll` from the MPU-6050. `tone` has no sensor mapping, so on the Daisy it stays at 4000 Hz.

## Upload to the Daisy

1. Put the Daisy Seed in bootloader mode (hold BOOT, press RESET, release BOOT).
2. Open `final patch.maxpat`. The `loadbang` sends `target mydef.json, blocksize 48, samplerate 48khz, boost 1` to Oopsy.
3. Click the Oopsy button. Oopsy exports the gen~, builds the firmware and flashes it to the Daisy.
