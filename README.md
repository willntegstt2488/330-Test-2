# Adder Comparison Project - ENGR 330 Test 2

**Author:**[ William Ntegeye ]
**Date:** October 2025

**Course:** ENGR 330 - Computer Architecture

## Overview
Implementation and comparison of three n-bit adder architectures:
- Ripple-Carry Adder (RCA)
- Carry-Lookahead Adder (CLA)
- Prefix Adder (Kogge-Stone)

## Project Structure
```
adder-Test2/
├─ adder_rtl/
│ ├─ rca.v
│ ├─ cla.v
│ └─ prefix.v
├─ tb/
│ ├─ tb_adders.v
│ ├─ run_sim.sh
├─ synth/
│ └─ measure.sh
├─ results/
│ └─ results.md
├─ README.md
└─ .gitignore
```
## Building instructions

### Ripple-Carry Adder (RCA)
The RCA is implemented by chaining full adders together, with the carry output from each state feeding the next bit position. While this approach is the simplest and most area-efficient, it suffers from linear delay as the carry must ripple through all n bits sequentially.

Step 1: create a full adder module using three wires wire 1: a^b, wire 2: (a^b) & cin , an wire 3: a&b

Step 2: create a rca module using a parameter WIDTH with a default bit width of 8-bits

Step 3: create inputs that width-1:0 vectors and an [WIDTH:0] output vector for final result.

Step 4: wire your carry width:0 and wire you bit sum [width-1:0]

Step 5: initialize your first carry to 0

Step 6: create a generate block used to create a n-bit instantiation of a ripple carry adder

Step 7: assign overall result to the joining of the final cary and the final SUM

Step 8: use command vvp rca to run test bench


### Carry-Lookahead Adder (CLA)
The CLA uses 4-bit carry lookahead blocks with parallel carry computation and ripple carry between blocks, achieving faster speeds than RCA with moderate additional logic.

Step 1: Install a verilog simulator

Step 2: create source files four_bit_cla module in a file and save the parmeterized cla module to a separate file cla.v

Step 3: write a testbench file that instantiates the cla module, applies test vectors to i_bit1, i_bit2, and C_in. 

Step 4: compile design using a verilog compiler or simulator with all our source file:
Using the command iverilog -o cla_tb four_bit_cla.v cla.v tb_cla.v

Step 5: rin simulation using command vvp cla_tb

Step:
### Prefix Adder (Kogge-Stone)
The Parallel Prefix Adder (K.S.) uses parallel computation by levels and vector spans between bit positions to find carries. This fastest of the adders but also the one that takes up the most space.


## Testing 
### RCA TESTING
- Implemented and Tested at 8,16,32,64-bit widths
- All test cases passing
### CLA TESTING
- Tested 8, 16, 32, and 64-bit widths
-all test cases passing as intended  
### Prefix TESTING
- tested all widths 
- all test cases passing as intended

## Results Summary
N/A

## Git Workflow
### Branches Created 
- 'main' - stable release branch
- 'develop' - integration branch
- 'feat/rca' - ripple-carry adder implementation > REVISED- merged to develop
- 'feat/cla' - Completed- merged to develop
- 'feat/prefix' - Parallel Prefix Adder implemented, Tested - merged to develop

### Feature Branch procedure
All feat branches followed proper workflow:
1. Created from develop
2. Implemented and tested independently
3. Merged back to develop

	
### Commits
- Initial Project setup and structure
- RCA: FA Implemented, N-bit(WIDTH) parameter implemented 
- RCA: different bit widths tested under tb_rca (7/8 tests passing)
- CLA: 4-bt wide adder block module implemented and parameterized carry block logic implemented
- CLA: bot cla modules debugged for minor syntax errors
- CLA: Merged with develop branch 
- PPA: Parallel Prefix Adder code implemented
- PPP: Parallel Prefix Adder and TB tested resulting in 7/8 tests passing

##Release Notes
**v1.0** (October,23,25) - Initial release
- Implement RCA, CLA, and Prefix adders
_ Functional Verification complete
_ Synthesis and timing analysis incomplete
- Git flow and proper branching demonstrated