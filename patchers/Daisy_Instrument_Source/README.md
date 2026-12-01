# Daisy motion-controlled instrument

Open `Final.maxpat` in Max with Gen and Oopsy installed. Keep `mydef.json` beside the patch. The original working files remain in the parent directory.

## Files

- `Final.maxpat`: editable Max/gen~ audio graph and Oopsy target message.
- `mydef.json`: Daisy Seed target, MPU-6050 reader and piezo input conditioning.
- `Final.cpp`, `Final.h`, `Final.json`: exported Gen DSP and graph representation. These are not a complete standalone Daisy firmware project; Oopsy supplies the hardware wrapper and build system.
- `gen_dsp/`: Gen export runtime dependencies, with original licensing notices.
- `diagnostics/esp32_mpu_test/`: independent ESP32 sensor test sketch, not Daisy firmware.
- `diagnostics/monitor_daisy.ps1`: reader for firmware that emits `MPU ...` USB serial records. The current target does not emit those records, so this monitor is retained only as an optional diagnostic tool.

## Hardware wiring

Physical Daisy Seed header numbers (not D-number aliases):

| MPU-6050 | Daisy Seed |
| --- | --- |
| VCC | 38: 3V3 Digital |
| GND | 40: DGND |
| SCL | 12: D11 / PB8 |
| SDA | 13: D12 / PB9 |

The sensor reader probes 0x68 and 0x69 at 100 kHz. The bundled local libDaisy register-access implementation expects the address shifted left once; retain that convention when using this version. Check the implementation before upgrading libDaisy.

## Processing

The target conditions audio input 1 using an approximately 80 Hz high-pass filter and a soft noise gate at 48 kHz. The Gen graph contains feedback delays, saturation, quantization and modulation before stereo output limiting.

The sensor reader updates at approximately 200 Hz. Pitch and roll are smoothed and normalized to 0â€“1; twist is mapped from Z angular velocity, and shake measures acceleration magnitude relative to its slow moving average.

Pitch mapping: `frequency = base_freq * 2 ** ((tilt_pitch - 0.5) * 4)`. At the default 220 Hz, tilt values 0, 0.5 and 1 give 55, 220 and 880 Hz. Roll controls chorus modulation depth: `depth_samples = tilt_roll * 300`; the delay varies as `400 + LFO * depth_samples`. At 48 kHz the depth spans 0–6.25 ms, with the original 150-sample depth at the centre. Twist and shake are target inputs available for future graph mappings.

## Build and checks

The target message selects `mydef.json`, 48 kHz, block size 48 and boost mode. Use Oopsy to compile and upload; exporting C++ alone does not flash the board. Bootloader mode is used for uploading, while normal firmware execution is required for audio processing.

The roll-to-depth update changes the chorus depth mapping in the patch, exported C++ and exported graph. JSON parsing, patch connection references and code-token equivalence were checked. Compilation and hardware operation have not been verified as part of this cleanup.
