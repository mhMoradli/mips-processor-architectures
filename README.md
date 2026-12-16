# MIPS Processor Architectures

Three processors, written in Verilog, for the Computer Architecture course at K. N. Toosi University of Technology: a single-cycle one, a multi-cycle one and a pipelined one. They were built one after another as the course's three projects, and each folder has its own README, source, testbenches and a report.

A warning before you go looking for a shared design: the three are not the same processor. The instructor gave a different instruction set for each project, so these aren't one CPU implemented three ways. What you can compare is the *style* of implementation, how the same kind of problem (fetch, decode, execute, remember the result) gets organized when you spend one cycle on it, several cycles, or overlap them. And despite the repo name, none of them is real MIPS. The course called them that, and the datapath ideas are MIPS-like, but that's as far as it goes.

| | Single-Cycle | Multi-Cycle | Pipelined |
|---|---|---|---|
| Data width | 16-bit | 8-bit | 8-bit |
| Instructions | 16 instructions, all 16 bits | 19-bit, five formats | 8 or 16 bits, mixed |
| Registers | 8 × 16-bit, `R0` is the accumulator | 8 × 8-bit, `r0` is always zero | 4 accumulators, plus a direction register |
| Memory | 4K × 16 each, separate instruction and data | 4096-word instruction memory, 256-byte data memory | 8192 × 8-bit data, 13-bit addresses |
| Cycles per instruction | 1 | 3 to 5 | 1 once the pipeline is full, with stalls on hazards |
| Interesting bit | everything happens in one clock period | a five-state controller decides what the datapath does each cycle | hazard detection, forwarding, and jumps decided in decode |

## Where to look

[`Single-Cycle/`](Single-Cycle) is the simplest and the place to start if you want to see the basic datapath. [`Multi-Cycle/`](Multi-Cycle) breaks execution into states and reuses hardware between them. [`Pipelined/`](Pipelined) is the longest and the least conventional of the three: instructions are one or two bytes, and a separate register (`DI`) decides which accumulator memory instructions use and what kind of jump a `JMP` is.

Every folder is laid out the same way:

```
src/          the Verilog design
testbench/    a testbench for each module, plus one for the whole processor
simulation/   waveform and log screenshots from the runs
docs/         the instructor's specification and my report
```

The report in each `docs/` folder is a translation. The original handouts and the reports I handed in are in Persian, and I redid them in English for this repo, so the English text follows the Persian one closely and isn't a fresh write-up.

## Running anything

The waveforms and screenshots all come from ModelSim, so that's what everything has been tried with. In each project, compile the files in `src/` together with the testbench you want and simulate the top-level testbench. The programs are loaded from a `program.hex` file at the start of the simulation, so keep it in the simulator's working directory. Each project's own README has the specifics, including the module and testbench names and the test program that gets executed.

## Author

Mohammadhossein Moradli, built during my bachelor's degree.
