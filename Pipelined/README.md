# Pipelined Processor in Verilog

The third and last project from my Computer Architecture course at K. N. Toosi University of Technology. It's a five-stage pipelined processor with an 8-bit datapath, a 13-bit address bus, and an instruction set where some instructions are one byte and the others are two. Nothing about the encoding is conventional, so most of this README is about how the instructions are put together.

## The instruction set

Four 8-bit accumulators (`AC0` to `AC3`) are the whole register file. On top of that there's a 13-bit PC, a 5-bit direction register `DI`, and three flags: carry, zero and negative (`CZN`).

`DI` is the odd one out. Instead of every instruction naming its own accumulator, a separate one-byte instruction, `LDI`, loads five bits into `DI`, and the memory instructions then pick their accumulator from `DI[4:3]`. The same register decides what kind of jump a `JMP` is, using `DI[2:1]`: `00` always, `01` on carry, `10` on zero, `11` on negative. So a conditional jump is really two instructions, an `LDI` and then the `JMP`.

| Kind | Size | Instructions | Layout |
|---|---|---|---|
| Address | 2 bytes | `LDA`, `STA`, `ADA`, `ANA` | 3-bit opcode, 13-bit address split over both bytes (top 5 bits in the low bits of byte one) |
| Accumulator | 1 byte | `MVR`, `ADR`, `ANR`, `ORR` | 4-bit opcode, 2-bit destination, 2-bit source |
| Jump | 2 bytes | `JMP` | opcode `110`, 13-bit target, same split as above |
| Load direction | 1 byte | `LDI` | opcode `111`, 5 bits going into `DI` |

`ADA` and `ADR` add the carry flag as well. Flags are set by the loads, the ANDs, the adds and the OR.

Because instructions are one or two bytes, the PC moves by 1 or 2, and the fetch stage works out which from the top bits of the byte it just read.

## The pipeline

The five stages are `IFStage`, `IDStage`, `EXEStage`, `MEMStage` and `WBStage`, with `IF2ID`, `ID2EXE`, `EXE2MEM` and `MEM2WB` between them, all wired together in `MIPS_Processor`. Address and data widths come from `ADDR_LEN` (13) and `WORD_LEN` (8) in `defines.v`, so those two constants are all you'd touch to resize things.

Jumps are decided in the decode stage. `conditionChecker` looks at the flags and the `DI` setting and raises `brTaken`; the fetch stage then loads the target address instead of the incremented PC.

For hazards there are two separate units. `hazard_detection` compares the source registers in decode against the destinations still in flight and, when it finds a dependency, freezes the PC and the `IF2ID` register and flushes `ID2EXE`, which puts one bubble into the pipeline. `forwarding_EXE` cuts down on those stalls by feeding ALU results from the MEM and WB stages straight back to the ALU inputs through three-input muxes.

## What's in the folder

```
.
├── src/             Verilog design files, including defines.v
├── testbench/       one testbench per module, plus the full-processor one
├── simulation/      ModelSim screenshots, numbered in the order the report uses them
├── docs/            the report (English) and the datapath figure
└── README.md
```

## Running it

Compile everything in `src/` (`defines.v` first, or at least on the include path) along with the testbench, and simulate `testbench` for the whole processor. The design sits inside it as `top_module`. For the individual blocks there are `tb_ALU`, `tb_regFile`, `tb_dataMem` and `tb_instructionMem`.

The program is read from `program.hex` when the simulation starts, so the file needs to be in the simulator's working directory. If you see `xx` all over the instruction memory, it wasn't found.

The full testbench prints a block of lines every cycle: what's in each stage, the flags, the memory signals and the whole register file. Most screenshots in `simulation/` are exactly those blocks.

## The test program

Pre-loaded in data memory: `0xAA` at address `0x20` and `0x55` at `0x21`. The program, as bytes:

```
E0           LDI  DI = 00000     (AC0, jumps always)
00 20        LDA  0x0020         AC0 = M[0x20]
E8           LDI  DI = 01000     (switch to AC1)
00 21        LDA  0x0021         AC1 = M[0x21]
91           ADR                 AC0 = AC0 + AC1
A1           ANR                 AC0 = AC0 & AC1
BC           ORR                 AC3 = AC3 | AC0
E0           LDI  DI = 00000
20 22        STA  0x0022         M[0x22] = AC0
40 21        ADA  0x0021         AC0 = AC0 + M[0x21]
60 20        ANA  0x0020         AC0 = AC0 & M[0x20]
E0           LDI  DI = 00000
C0 16        JMP  0x0016
80 80        MVR  AC0, AC0       (two NOPs)
E4           LDI  DI = 00100     (jump on zero)
C0 1B        JMP  0x001B
C0 19        JMP  0x0019
80           MVR  AC0, AC0
```

It leans on `LDI` a lot, which is why the log is full of bubbles: each one sets `DI` right before something needs it, and the hazard unit stalls for a cycle every time. The report walks through the first 21 cycles one by one, from the first `LDI` filling the pipeline to the first jump being taken. By cycle 19 the register file holds `AC0 = AA`, `AC1 = 55`, `AC3 = AA`, and `0x55` has been stored at `0x22`.

![Datapath](docs/datapath.png)

The figure above is the standard textbook pipeline datapath, which is where I started from. It shows the idea of the stages and registers, but it isn't a drawing of this exact design (no `DI`, no byte-wise fetch).

## Report

`docs/Pipeline_Processor_Report.docx` is the write-up I submitted, translated from Persian into English: the specification, the design of each stage, the module testbenches and the cycle-by-cycle log analysis.
