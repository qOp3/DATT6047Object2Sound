# Drumstick effects example (Max + Daisy)

Open `Drumstick_Effects_Example.maxpat` in Max with Gen and Oopsy installed. Keep `mydef.json` beside the patch. This folder follows the same layout as `Daisy_Instrument_Source`.

## Files

- `Drumstick_Effects_Example.maxpat`: Max test patch. It has file or mic input, the instrument gen~ (embedded in the patch, export name `drumstick_fx`), motion test controls, wet/dry mix, scope, spectrum and stereo recording.
- `mydef.json`: Daisy Seed target, MPU-6050 reader and piezo input conditioning. This is the same file as in `Daisy_Instrument_Source`.
- `drumstick_fx.cpp`, `drumstick_fx.h`, `drumstick_fx.json`: exported Gen DSP and graph representation. The gen~ code is identical to `Final.maxpat`, so these files are the `Final` export with the namespace renamed to `drumstick_fx`. They are not a complete standalone firmware project; Oopsy supplies the hardware wrapper and build system.
- `gen_dsp/`: Gen export runtime dependencies, with original licensing notices.
- `diagnostics/`: ESP32 MPU-6050 test sketch and USB serial monitor (optional tools, not Daisy firmware).

## Patch signal flow

1. Input: `sfplay~` (audio file) or `ezadc~` (mic / contact mic), chosen with the menu and `selector~`.
2. gen~ instrument: two comb resonators, tanh saturation and lo-fi, chorus, comb reverb and a 140 BPM pump. Outputs are stereo left and right.
3. Mix: WET = gen~ left and right; DRY = the selected input without processing. Each channel then goes through `+~` and `clip~ -0.88 0.88`.
4. Output: `ezdac~`, `scope~`, `spectroscope~` and `sfrecord~ 2`.

## Parameters

| Parameter | Range | Effect |
| --- | --- | --- |
| `tilt_pitch` | 0–1 (default 0.5) | Pitch: `base_freq * 2 ** ((tilt_pitch - 0.5) * 4)`, 55–880 Hz at 220 Hz |
| `tilt_roll` | 0–1 (default 0.5) | Chorus depth: 0–300 samples (0–6.25 ms at 48 kHz) |
| `base_freq` | 50–2000 Hz (default 220) | Centre pitch |

In Max, the on-screen number boxes send these parameters. On the Daisy, `mydef.json` maps them from the MPU-6050.

## Upload to the Daisy

On load, the patch sends `target mydef.json, blocksize 48, samplerate 48khz, boost 1` to Oopsy. Put the Daisy Seed in bootloader mode (hold BOOT, tap RESET, release BOOT), then compile and upload with Oopsy. Only the gen~ code runs on the Daisy. The file player, faders, scope and recorder work only in Max.

## Checks

The patch JSON and all cord references were checked, and the embedded gen~ is identical to `Final.maxpat`. Compilation and hardware operation have not been verified.
