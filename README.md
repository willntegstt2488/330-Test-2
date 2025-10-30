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
## Architecture Descriptions

### Ripple-Carry Adder (RCA)
The RCA is implemented by chaining full adders together, with the carry output from each state feeding the next bit position. While this approach is the simplest and most area-efficient, it suffers from linear delay as the carry must ripple through all n bits sequentially.
### Carry-Lookahead Adder (CLA)
The CLA uses 4-bit carry lookahead blocks with parallel carry computation and ripple carry between blocks, achieving faster speeds than RCA with moderate additional logic.
### Prefix Adder (Kogge-Stone)
The Parallel Prefix Adder (K.S.) uses parallel computation by levels and vector spans between bit positions to find carries. This fastest of the adders but also the one that takes up the most space.
## Build Instructions
*( )*
## Testing 
### RCA TESTING
- Implemented and Tested at 8,16,32,64-bit widths
- All test cases passing
### CLA TESTING
- Tested 8, 16, 32, and 64-bit widths
-all test cases passing as intended  

## Results Summary
*( )*

## Git Workflow
### Branches Created 
- 'main' - stable release branch
- 'develop' - integration branch
- 'feat/rca' - ripple-carry adder implementation > REVISED- merged to develop
- 'feat/cla' - Completed- merged to develop
- 'feat/prefix' - Parallel Prefix Adder implemented, untested 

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


##Release Notes
**v1.0** (October,23,25) - Initial release
- Implement RCA, CLA, and Prefix adders
_ Functional Verification complete
_ Synthesis and timing analysis incomplete
- Git flow and proper branching demonstrated