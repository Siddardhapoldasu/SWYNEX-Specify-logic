# SWYNEX VLSI Design Internship – Task 01: Specify Logic

## Project overview
This project implements a combinational logic function in Verilog HDL for the fictional practice controller in Task 01. It documents the inferred Boolean function, truth table, simulation setup, and selected validation cases.

## Tools
- Verilog HDL
- Icarus Verilog (`iverilog`) for compilation
- VVP for simulation
- Windows Command Prompt

## Inputs and output
| Signal | Description |
|---|---|
| reset | Reset control input |
| enable | Enable input |
| input_a | First data input |
| input_b | Second data input |
| output_y | Logic output |

All signals are one-bit binary values.

## Boolean function
The practice data supports the following function:

```verilog
assign output_y = (~reset) & enable & input_a & input_b;
```

The output is 1 only for reset=0, enable=1, input_a=1, and input_b=1.

## Clock and reset assumptions
- The implementation is combinational; there is no clock input or sequential state.
- In the supplied practice data, reset=1 corresponds to output=0 for all listed combinations. This is interpreted as an active-HIGH reset for this logic function.
- The provided data does not specify synchronous/asynchronous reset timing or any clock behavior. No timing behavior is claimed.

## Truth table
`truth_table.csv` contains all 16 combinations of the four one-bit inputs. Only T08 produces output 1.

## Files
- `logic.v`: combinational logic module.
- `logic_tb.v`: testbench with manually assigned cases.
- `truth_table.csv`: complete truth table.
- `validation-results.csv`: selected test observations.
- `evidence/`: add the actual simulation screenshot here.

## Compile and run
From the project directory:

```cmd
iverilog -o logic_sim logic.v logic_tb.v
vvp logic_sim
```

Recompile after changing the testbench before running the simulator.

## Validation
The four manually tested cases produced observed outputs 0, 0, 1, and 0, respectively. These matched the expected Boolean function. The validation CSV records three representative cases: enable disabled, all conditions satisfied, and reset asserted.

## Limitations
- This is a combinational logic exercise, not a physical hardware test.
- No clock or reset timing specification was supplied.
- Only selected cases were manually simulated; the full 16-row truth table is documented separately.
- The practice data is synthetic.
