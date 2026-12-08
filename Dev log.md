# Drumstick Controlled Music and Audio Processing

## Week 1 — Research and Initial Design
- **Progress:** We researched existing percussion-based and gesture-controlled digital instruments for inspiration and sketched an initial concept for a drumstick that controls music and audio processing. We outlined the basic system: sensors on the drumstick capture strikes and movement, and the signals are sent to software that shapes the sound.
- **Insights:** We learned that a drumstick interface should capture both how hard it is struck and how it moves, so the design will likely need more than one type of sensor.
- **Next steps:** Study reference projects in more detail, choose candidate sensors, and start exploring audio processing and rhythm control in Max.
- **Roadblocks:** The project is still at the concept stage, and we have not yet chosen the specific hardware or software tools.

## Week 2 — Max Audio Processing and Rhythm Control
- Progress: We researched the Hybrid Drum project and planned a drumstick interface using piezo and motion sensors.
- Insights: We learned that piezo readings represent relative strike intensity.
- Next steps: Develop the circuit schematics and expand the Max patch.
- Roadblocks: The drumstick and sensor circuits have not been assembled.

## Week 3 — Group Formation and Project Planning
- **Progress:** We formed our project group and started discussing how to develop and implement our project. We explored the overall concept and possible technical approaches.
- **Next steps:** Finalize the project concept, divide responsibilities among group members, and research the hardware and software needed for implementation.
- **Roadblocks:** The project is still in the early planning stage, and we need to determine the technical requirements and implementation details.

## Week 4 — Research on AI-Based Sound Generation and Hardware Planning

- **Progress:** We started researching different approaches to sound generation and initially decided to explore the RAVE plugin in Max/MSP for AI-based audio synthesis and timbre transformation. We also conducted preliminary research on the required hardware components and created an initial equipment list for the project.
- **Insights:** We learned that RAVE (Realtime Audio Variational Autoencoder) can generate and transform audio in real time using trained neural networks, offering new possibilities for creating unique percussion sounds. We also gained a better understanding of the hardware requirements for capturing and processing piezo sensor signals.
- **Next steps:** Set up the RAVE plugin in Max/MSP, explore available pretrained models, finalize the equipment list, and begin acquiring the necessary components.
- **Roadblocks:** We are still in the research and planning stage. The required hardware has not yet been fully acquired, and RAVE has not been tested with the physical piezo sensor.

## Week 5 — Piezo Circuit and 3D Drumstick Design

- **Progress:** The piezo components arrived. We started designing a preamplifier circuit and a 3D-printable drumstick based on the piezo sensor's dimensions.
- **Insights:** We learned that piezo sensors require proper signal amplification and protection to capture vibration signals reliably.
- **Next steps:** Assemble and test the amplifier circuit, finalize the 3D drumstick model, and print the prototype.

## Week 6 — Piezo Circuit Assembly and Container Prototype

- **Progress:** We started assembling the amplifier and protection circuits. We also measured the piezo sensor's peak voltage, which reached approximately 18V, and designed the first version of the 3D-printable piezo container.
- **Insights:** We discovered that piezo sensors can generate high voltage spikes, making input protection essential. We also learned the importance of leaving enough space for wiring in the 3D design.
- **Next steps:** Continue testing the amplifier and protection circuits, revise the container to accommodate the wiring, and print an improved prototype.
- **Roadblocks:** The first container design did not leave enough room for the wires, preventing the lid from closing properly.

## Week 7 — Piezo Container Redesign and Drumstick Development

- **Progress:** We designed the second version of the piezo container lid and started developing the 3D-printable drumstick. We also continued assembling the amplifier and protection circuits. Additionally, we tested the piezo sensor by connecting it directly to an amplifier and speaker, and the results were promising.
- **Insights:** We learned how to improve the mechanical design by considering wiring space, component placement, and assembly requirements. The audio test also demonstrated that the piezo sensor can effectively capture vibrations and produce audible sounds.
- **Next steps:** Print and test the updated container and drumstick, complete the circuit assembly, and test the piezo sensor with the preamplifier.
- **Roadblocks:** The circuit assembly is still in progress, and the updated 3D-printed components have not yet been fully tested.

### Piezo Audio Test

We connected the piezo sensor directly to a guitar amplifier to test its ability to capture vibrations and produce sound. The results were promising.

![Piezo sensor connected to a guitar amplifier](imgs/piezo_with_speaker.jpg)
## Week 8 — Max Development, RAVE Testing, and Audio Troubleshooting

- **Progress:** We developed the Max prototype with playlist and microphone inputs, connected audio effects, rhythm controls, and recording. We also changed the interface to a basic Max style and organised the objects and patch cords.
- **Insights:** We learned how audio signals and control messages work together. Clearer connections make the processing chain easier to understand and troubleshoot.
- **Next steps:** Check the loaded audio file, DSP, volume, and output device settings to locate the no-sound problem. Continue developing conventional DSP-based audio effects, test microphone processing, and prepare for sensor integration.
- **Roadblocks:** The Max patch is not producing sound in our current setup, and the cause has not been confirmed. The connection between the physical sensors and Max still needs testing.

### RAVE Testing and Design Decision

We also tested RAVE for AI-based sound generation. However, we noticed significant latency even when running it on a PC. We also found that each pretrained model tended to produce sounds with a particular timbral character. Even when we tested different impact sounds, the output remained within a similar sound style and did not produce the unexpected or diverse sound effects we had hoped for.

Considering the latency and limited sound diversity observed during our tests, we decided to stop using RAVE and focus on conventional DSP-based audio processing. This approach would give us more direct control over sound transformation and better suit the real-time interaction requirements of our instrument.
## Week 9 — Simplifying the Max Patch and Comparing Audio

- **Progress:** We arranged the input, tone controls, recording, and output from left to right on one screen. We kept three tone knobs and added a way to record the same four seconds before and after processing.
- We also started experimenting with attaching the piezo sensor to different objects and capturing vibrations by striking the objects instead of hitting the sensor directly.
- **Insights:** The new layout makes it easier to follow where the sound goes. Recording both versions of the same strike helps us hear what the tone controls change.
- We found that indirectly capturing vibrations through objects can reduce the high voltage spikes caused by directly striking the piezo sensor.
- **Next steps:** Test playback with the demo audio, then connect the piezo sensor and compare soft and hard strikes.
- **Roadblocks:** We still need to confirm that the updated patch plays sound on our setup and receives a clear signal from the piezo sensor.

## Week 10 — Optimizing the Max Patch and Integrating the Accelerometer

- **Progress:** We added an accelerometer and implemented corresponding motion-control functionality in the Max patch. We also redesigned the 3D-printed components, using a soda can as a resonance chamber and a custom 3D-printed connector to attach the can to the electronic components. Additionally, we created a 3D Gaussian Splatting (3DGS) model of the circuit to document the wiring and component layout, providing a visual reference for future circuit reassembly.

  [Interactive 3DGS Circuit Model](https://superspl.at/scene/47c99ddb)

- **Insights:** The accelerometer introduces an additional way to control sound through movement. Using a soda can as a resonance chamber also allows us to explore different acoustic properties. The 3DGS model provides an intuitive way to document the physical circuit and inspect its connections from different angles.

- **Next steps:** Complete the assembly of the drumstick and test the integrated system.

- **Roadblocks:** The accelerometer connection is unstable, and the sensor is frequently not detected by the Daisy Seed. We have not yet found a reliable solution. Currently, restarting the board several times is our only workaround.

### Additional Log — November 25

- **Hardware Issue:** After returning home on November 25, I found that the device was no longer producing sound. After testing the circuit with a multimeter, I found that both Pin 6 and Pin 7 of the MCP6002 operational amplifier measured 0 V. After replacing the amplifier, the device was able to produce sound normally again.
- **Possible Cause:** I suspect that the piezo sensor was left connected during transportation. Accidental impacts may have generated high-voltage spikes that damaged the amplifier.
- **Lessons Learned:** Disconnect the piezo sensor during transportation and further improve the voltage protection circuit to prevent similar hardware failures.

- ### Additional Log — December 1

- **Patch Update:** I updated `Drumstick_Effects_Example.maxpat` to match our project. The missing `drumstick_fx.gendsp` was replaced with the final instrument code from `Final.maxpat`, embedded inside the patch. I also removed a cord that sent the microphone straight into gen~, changed the output to true stereo, and added test controls for `tilt_pitch`, `tilt_roll` and `base_freq`. A `loadbang` now sends our Daisy target (`mydef.json`, 48 kHz, block size 48) to Oopsy.
- **Reason:** The old patch depended on an external file that was not in the project, so gen~ would be empty on other computers. The mic cord also mixed the microphone into the sound even when the file input was selected.
- **Next Step:** Test the patch in Max, then put `mydef.json` in the same folder and upload it to the Daisy Seed with Oopsy.
### Additional Log — December 4

- **New Sound Engine:** We built a second gen~ patch, `piezo_instrument.maxpat`, that works differently from our resonator instrument. It is a stereo delay made only of gen~ objects (no codebox). `tilt_pitch` sets the left echo time from 50 to 550 ms, and the right echo is 1.5 times longer. `tilt_roll` sets the feedback from 0 to 0.7. A low-pass filter in the feedback path (`tone`, 200–12000 Hz, default 4000 Hz) makes each repeat darker. This patch continues the Max test patch from December 1, which has been removed from the repository.
- **Source Folder:** We exported the patch with Oopsy and organised it as `patchers/piezo_instrument/`, using the same layout as `Daisy_Instrument_Source`: the patch, the exported `.cpp`, `.h` and `.json`, `gen_dsp/`, `mydef.json`, `diagnostics/` and a README.
- **Testing in Max:** At first the patch made no sound with the file input selected. After switching the input to "Mic / contact mic", the WET and DRY meters, the oscilloscope and the spectrum all showed the signal passing through the delay. We recorded the screen as evidence.
- **Uploading to the Daisy:** `Final.maxpat` was uploaded to the Daisy Seed with Oopsy, and the Oopsy panel showed "compiling", "generated code" and "flashed". When we tried to upload `piezo_instrument.maxpat`, Oopsy compiled the code but reported "daisy not ready on USB", so it was not uploaded.
- **Documentation:** We started the project website for GitHub Pages, based on this Dev log, our proposal and the patch files.
- **Next Steps:** Put the Daisy Seed into bootloader mode and upload `piezo_instrument.maxpat`. Record audio directly from the Daisy output for the website. Check whether the I²C bus recovery in `mydef.json` solves the unstable accelerometer connection.
- **Roadblocks:** `tone` is not yet mapped to a sensor, so on the Daisy it stays at 4000 Hz. The delay time is not smoothed, so tilting while echoes are ringing produces pitch glides.

![Final project](imgs/instrument.jpg)
