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
Adder-Test2/
-adder_rtl/    # Verilog source files
-tb/           # TestBenches and Simulation scripts
-synth/        # Synthesis scripts
-results/      # Reports and analysis
-README.md
- .gitignore
```
## Architecture Descriptions

### Ripple-Carry Adder (RCA)
The RCA is implemented by chaining full adders together, with the carry output from each state feeding the next bit position. While this approach is the simplest and most area-efficient, it suffers from linear delay as the carry must ripple through all n bits sequentially.
### Carry-Lookahead Adder (CLA)

### Prefix Adder (Kogge-Stone)

## Build Instructions
*( )*
## Testing 
*( )*
## Results Summary
*( )*
## Git Workflow

### Branches Created 
- 'main' - stable release branch
- 'develop' - integration branch
- 'feat/rca' - ripple-carry adder implementation > REVISED

### Commit history
- Initial Project setup and structure
- RCA: FA Implemented, N-bit(WIDTH) parameter implemented 
- RCA: different bit widths tested under tb_rca
##Release Notes
**v1.0** (October,23,25) - Initial release
- Implement RCA, CLA, and Prefix adders
_ Functional Verification complete
_ Synthesis and timing analysis incompletegitgit