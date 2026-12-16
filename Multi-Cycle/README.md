# Multi-Cycle Processor in Verilog

Second project of the Computer Architecture course at K. N. Toosi University of Technology. Same idea as the single-cycle one, but this time the instruction set is different (8-bit data, 19-bit instructions) and every instruction is stretched over several clock cycles instead of one. A small state machine decides what the datapath does in each of them.

Splitting the work this way means the clock only has to be as slow as the slowest *step*, not the slowest whole instruction. That's the entire point of the exercise, and it's why this design needs three to five cycles per instruction where the previous one needed one.

## The machine

Eight 8-bit registers, `r0` to `r7`, with `r0` hardwired to zero. That matters in practice: there's no "load immediate", so to put a constant in a register you add it to `r0`, e.g. `ADDI R1, R0, 10`. Two flags, `Z` and `C`, are updated by the ALU instructions and read by the branches. Instruction memory holds 4096 words (12-bit address); data memory is 256 bytes with an 8-bit address. They're separate.

There are five instruction formats, all 19 bits:

| Format | Layout | Instructions |
|---|---|---|
| ALU reg-reg | `00` fn rd r1 r2 (5 unused) | `ADD`, `ADDC`, `SUB`, `SUBC`, `AND`, `OR`, `XOR` |
| ALU reg-immediate | `01` fn rd r1 const8 | the same seven, with an 8-bit constant instead of `r2` |
| Memory | `100` fn rd r1 disp8 | `LDM`, `STM` |
| Branch | `101` fn (6 unused) disp8 | `BZ`, `BNZ`, `BC`, `BNC` |
| Jump | `11100` (2 unused) addr12 | `JUMP` |

`ADD`/`SUB` and friends set `Z` and `C`; the logic ones set `Z` and clear `C`. Memory addresses are `r1` plus the signed `disp`.

The controller has five states: fetch (0), decode (1), execute (2), memory access (3) and write-back (4). Not every instruction visits all of them. A branch or jump is done after execute, a store skips write-back, and only a load goes through all five. In the logs that comes out as 3 cycles for `BZ` and `JUMP`, 4 for `ADDI`, `ADD`, `SUB` and `STM`, and 5 for `LDM`.

## What's in the folder

```
.
├── src/               Verilog design files
├── testbench/            testbenches for each module plus the full-processor one
├── simulation/   screenshots from ModelSim, numbered in the order the report uses them
└── docs/                 the report, plus the two diagrams from it
```

## Running it

Compile everything in `src/` and the testbench you're after, then simulate `MIPS_Multi_Cycle_tb` for the whole processor. `tb_ALU`, `tb_Reg_File`, `tb_Data_Memory` and `tb_Instruction_Memory` cover the modules one by one.

The instruction memory is filled from `program.hex` when the simulation starts. Put it where the simulator looks (usually the working directory), otherwise the CPU will happily fetch `xxxxx` forever.

The full testbench prints one line per clock cycle with the time, PC, state, current instruction, ALU output, flags and the main control signals. Most of the screenshots in `simulation/` are those lines, and they're the quickest way to follow what the machine is doing.

## The test program

Ten instructions, loaded from `program.hex`:

```
2080A   ADDI R1, R0, 10
21005   ADDI R2, R0, 5
01940   ADD  R3, R1, R2
4980F   STM  R3, address(R0 + 15)
4600F   LDM  R4, address(R0 + 15)
0AC60   SUB  R5, R4, R3
53002   BZ   2
23063   ADDI R6, R0, 99
23001   ADDI R6, R0, 1
70000   JUMP 0
```

R3 gets 10 + 5 = 15, goes out to memory address 15 and comes back into R4. Subtracting the two gives zero, which sets `Z`, so the `BZ` is taken and the PC goes from 7 to 9. That skips both `ADDI R6` lines (they're there to prove the branch works; if R6 ever shows up non-zero, something's wrong). The `JUMP` at the end sends the PC back to 0 and the program repeats.

When it settles, the register file reads `R1 = 0a`, `R2 = 05`, `R3 = 0f`, `R4 = 0f`, `R5 = 00`, and data memory address `0x0f` holds `0f`.

## Report

`docs/Multi-Cycle_Processor_Report.docx` has the write-up I submitted, translated into English from the original Persian: the instruction set, the datapath, each module's testbench and an instruction-by-instruction walk through the log above.
