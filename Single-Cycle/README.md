# Single-Cycle Processor in Verilog

This is the first project from my Computer Architecture course at K. N. Toosi University of Technology: a 16-bit single-cycle processor written in Verilog, with testbenches for every module and for the whole CPU. The multi-cycle and pipelined versions of the same ISA are in their own folders in this repo.

The instruction set is a small accumulator-style one handed out by the instructor. Nothing here is real MIPS, even though the course calls it "MIPS-style"; there are 16 instructions, all of them 16 bits wide, and one register (`R0`) does most of the work.

![Datapath](docs/datapath.png)

## The machine

There are eight 16-bit registers, `R0` to `R7`. `R0` is the accumulator, so almost every instruction reads it, writes it, or both. `Add R3` means `R0 = R0 + R3`, and `Addi 10` means `R0 = R0 + 10`. Instructions and data live in two separate memories, each 4K words of 16 bits, so a 12-bit address reaches every word.

Instructions come in four formats, picked by how the bits are split:

| Format | Layout | Instructions |
|---|---|---|
| A | 4-bit opcode, 12-bit address | `Load`, `Store`, `Jump` |
| B | 4-bit opcode, 3-bit register, 9-bit address | `BranchZ` |
| C | 4-bit opcode (always `1000`), 3-bit register, 9-bit function | `MoveTo`, `MoveFrom`, `Add`, `Sub`, `And`, `Or`, `Not`, `Nop` |
| D | 4-bit opcode, 12-bit immediate | `Addi`, `Subi`, `Andi`, `Ori` |

`BranchZ Ri, adr-9` takes the branch when `R0` equals `Ri`. Since the target is only 9 bits, it overwrites the low 9 bits of the PC and leaves the top three alone. That means a branch can only land inside the current 512-word block, which is easy to forget.

The full opcode and function table is in the report, along with the ALU operation codes.

## What's in the folder

```
.
├── src/               Verilog design files
├── testbench/            one testbench per module, plus the full CPU testbench
├── simulation/   waveform and memory-view screenshots, numbered in the order the report uses them
├── docs/                 the report (English), the datapath figure, the instruction formats
└── program.exe           a simple program to test Processor
```

## Running it

The screenshots were taken in ModelSim, so that's what I'd use. Compile everything in `src/` together with the testbench you want, then simulate `CPU_tb` for the full processor. `ALU_tb`, `RegisterFile_tb`, `DataMemory_tb` and `InstructionMemory_tb` test the pieces one at a time.

One thing that will trip you up: the instruction memory loads `program.hex` when the simulation starts, so the file has to be somewhere the simulator can find it, normally its working directory. If every instruction comes out as `xxxx`, that's the reason.

## The test program

The CPU testbench runs a short program that touches every part of the datapath: immediates, register moves, a store and a load through data memory, a taken branch, and a final jump to itself so the machine just sits there.

```
C00A   Addi 10         R0 = R0 + 10
8201   MoveTo R1       R1 = R0
C005   Addi 5          R0 = R0 + 5
8401   MoveTo R2       R2 = R0
10A0   Store 0x0A0     M[0x0A0] = R0
D005   Subi 5          R0 = R0 - 5
4209   BranchZ R1, 9   taken, R0 == R1
C001   Addi 1          skipped
8080   Nop             skipped
00A0   Load 0x0A0      R0 = M[0x0A0]
E007   Andi 7          R0 = R0 AND 7
200B   Jump 0x00B      loops on itself
```

After `Subi 5`, `R0` is back to `000a`, the same as `R1`, so the branch goes to address 9 and steps over the `Addi 1` and the `Nop`. The `Load` then pulls `000f` back out of memory and the `Andi` masks it down. The processor ends up with `R0 = 0007`, `R1 = 000A`, `R2 = 000F`, and `M[0x0A0] = 000F`, which is what the waveforms show.

![Final PC waveform](simulation/21_cycle10_jump_pc_waveform.png)

Each cycle has its own screenshot in `simulation/` (the register file after every instruction, the data memory after the store, the PC during the branch), and the report walks through them in order.

## Report

`docs/Single-Cycle_Processor_Report.pdf` is the write-up I handed in, translated from Persian to English. It covers the instruction set, the datapath, each module's testbench and the cycle-by-cycle run above.
