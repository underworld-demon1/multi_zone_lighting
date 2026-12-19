# Multi-Zone Lighting Control System

**Group 12 | FPGA Programming for IoT (CSE 2596)**  
**Platform:** Vicharak Shrike Lite (SLG47910V)  
**HDL:** Verilog HDL

## Overview

This project implements a four-zone lighting controller using Boolean OR-gate logic on the Vicharak Shrike Lite FPGA board.

Four push buttons (`B1`–`B4`) control four LED outputs (`Z1`–`Z4`). Buttons B1, B2 and B3 independently control their corresponding zones. Button B4 is the **master switch**: when pressed, it turns on all four zones.

The design is combinational. LEDs remain on only while the corresponding button(s) are held; the circuit does not latch or remember button presses.

## Features

- Independent control of lighting zones 1, 2 and 3.
- B4 master control switches all four zones on.
- Simple combinational logic using OR operations.
- Verilog RTL with a ForgeFPGA-compatible top-level module.
- Self-checking testbench covering all 16 input combinations.

## Logic

The Boolean equations are:

| Output | Boolean expression | Behaviour |
|---|---|---|
| Z1 | `B1 OR B4` | B1 controls zone 1; B4 also turns it on |
| Z2 | `B2 OR B4` | B2 controls zone 2; B4 also turns it on |
| Z3 | `B3 OR B4` | B3 controls zone 3; B4 also turns it on |
| Z4 | `B4` | Zone 4 is controlled by B4 |

In Verilog, the OR operator is `|`.

### Expected operation

| Button condition | LEDs ON |
|---|---|
| No button pressed | None |
| B1 only | Z1 |
| B2 only | Z2 |
| B3 only | Z3 |
| B1 + B2 | Z1, Z2 |
| B1 + B2 + B3 | Z1, Z2, Z3 |
| B4 (master) | Z1, Z2, Z3, Z4 |
| B4 with any combination of B1–B3 | Z1, Z2, Z3, Z4 |

## Repository structure

```text
Group12-Multi-Zone-Lighting/
├── README.md
├── src/
│   └── multi_zone_lighting.v
├── testbench/
│   └── tb_multi_zone_lighting.v
└── .gitignore
```

## Hardware requirements

- Vicharak Shrike Lite FPGA board (SLG47910V)
- 4 momentary push buttons
- 4 LEDs
- 4 × 10 kΩ pull-down resistors for button inputs
- 4 × 330 Ω current-limiting resistors for LEDs
- Breadboard and jumper wires
- USB-C cable

### GPIO mapping

The following mapping is recorded in the project report and should be reproduced in the ForgeFPGA I/O Planner:

| Verilog signal | FPGA GPIO | Direction | Connected component |
|---|---:|---|---|
| `btn1` | GPIO8_IN | Input | Push button B1 |
| `btn2` | GPIO9_IN | Input | Push button B2 |
| `btn3` | GPIO12_IN | Input | Push button B3 |
| `btn4` | GPIO13_IN | Input | Push button B4 (master) |
| `led1` / `led1_en` | GPIO2_OUT / GPIO2_OE | Output | LED Z1 |
| `led2` / `led2_en` | GPIO7_OUT / GPIO7_OE | Output | LED Z2 |
| `led3` / `led3_en` | GPIO0_OUT / GPIO0_OE | Output | LED Z3 |
| `led4` / `led4_en` | GPIO1_OUT / GPIO1_OE | Output | LED Z4 |

### Wiring notes

- Each button input is connected to 3.3 V when pressed.
- A 10 kΩ pull-down resistor connects each button input to GND so the input reads logic 0 when released.
- Each LED output is connected in series with a 330 Ω resistor; the LED cathode returns to GND.
- Use a common ground between the FPGA board and breadboard.
- Use 3.3 V logic only. Do not apply 5 V to FPGA GPIO pins.

## Simulation

The testbench uses Icarus Verilog syntax and checks all 16 combinations of the four input buttons.

Install Icarus Verilog, then run these commands from the repository root:

```bash
iverilog -o sim src/multi_zone_lighting.v testbench/tb_multi_zone_lighting.v
vvp sim
```

The testbench prints `PASS` or `FAIL` for each input combination and writes `lighting.vcd`.

To inspect the waveform with GTKWave:

```bash
gtkwave lighting.vcd
```

A successful test run should end with:

```text
ALL 16 TESTS PASSED
```

## FPGA implementation

1. Create a ForgeFPGA project for the SLG47910V in Go Configure Software Hub.
2. Add `src/multi_zone_lighting.v` as the RTL source.
3. Set `multi_zone_lighting` as the top-level module.
4. Assign the GPIO pins using the mapping table above.
5. Synthesize the design and resolve any reported errors.
6. Generate the bitstream and program the Shrike Lite using the board's documented programming procedure.
7. Test the buttons and LEDs on the assembled circuit.

**Important:** The `(* top *)` and `(* iopad_external_pin *)` attributes in the top-level module are included for the ForgeFPGA flow. The testbench instantiates `zone_logic` directly for simulation.

## Limitations

- Outputs are not latched; LEDs are on only while a button is held.
- No button debouncing, timer, sensor, wireless connectivity or IoT networking is implemented.
- Zone 4 has no independent button; it is controlled by the master button B4.
- When B4 is held, zones 1–3 cannot be turned off independently.
- The LEDs are low-voltage demonstrations and do not directly switch mains-powered lamps.

## Contributors

- Jay Prakash Nayak
- Sourav Sundar Sahoo
- Pritam Dash
- Member 4 — update with the correct name before publishing

## Course

FPGA Programming for IoT — CSE 2596  
Department of CSE (Internet of Things)  
Siksha 'O' Anusandhan  
Academic Session: 2026–27

## License

Add a license if you intend to permit reuse or redistribution. No license is specified in the project report.
