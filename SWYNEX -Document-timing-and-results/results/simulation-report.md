# Task 4 – Document Timing and Results

## 1. Project Overview

Project: Digital Controller (Simulated)

The objective of this task is to document the simulation results, verify the digital controller behaviour and record validation evidence.

## 2. Tools Used

- Visual Studio Code
- Icarus Verilog
- GTKWave

## 3. Simulation Results

The digital controller testbench was compiled and simulated successfully.

- Total tests passed: 18
- Total tests failed: 0
- Simulation status: PASS

## 4. Timing and Waveform Analysis

The generated waveform was inspected using GTKWave.

The following signals were observed:

- Reset
- Enable
- Input A
- Input B
- Output Y

The waveform evidence is saved as `waveform-evidence.png`.

## 5. Validation Evidence

The following files are included:

- simulation-log.txt
- simulation-evidence.png
- waveform.vcd
- waveform-evidence.png
- validation-results.csv

## 6. Assumptions and Limitations

- The project was tested using simulation rather than physical hardware.
- Results depend on the supplied testbench and simulation inputs.
- The simulation does not establish real-world hardware timing performance.

## 7. Conclusion

The simulation completed with 18 passing tests and zero failing tests. The generated waveform and validation records provide evidence of the simulation results.
