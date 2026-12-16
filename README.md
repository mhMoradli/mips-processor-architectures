# MIPS Processor Architectures

Three processors in Verilog, built as the projects of the Computer Architecture course at K. N. Toosi University of Technology: single-cycle, multi-cycle and pipelined. Each one has its own instruction set from the instructor, so they aren't one CPU implemented three ways, and "MIPS" is just what the course called them. What you can compare is the implementation style.

| | Single-Cycle | Multi-Cycle | Pipelined |
|---|---|---|---|
| Data width | 16-bit | 8-bit | 8-bit |
| Instructions | 16, all 16 bits | 19 bits, five formats | 8 or 16 bits, mixed |
| Registers | 8 × 16-bit, `R0` is the accumulator | 8 × 8-bit, `r0` is always 0 | 4 accumulators and a direction register |
| Cycles per instruction | 1 | 3 to 5 | 1 once full, stalls on hazards |
| Interesting bit | everything in one clock period | a five-state controller | hazard detection and forwarding |

## [Single-Cycle](Single-Cycle)

<table>
<tr>
<td width="50%"><img src="Single-Cycle/docs/datapath.png" alt="Single-cycle datapath"></td>
<td width="50%"><img src="Single-Cycle/simulation/17_cycle07_branchz_pc_waveform.png" alt="PC jumping from 6 to 9 on a taken branch"></td>
</tr>
<tr>
<td align="center"><sub>Datapath</sub></td>
<td align="center"><sub>A taken <code>BranchZ</code>: the PC goes from 6 straight to 9</sub></td>
</tr>
</table>

## [Multi-Cycle](Multi-Cycle)

<table>
<tr>
<td width="50%"><img src="Multi-Cycle/docs/datapath.png" alt="Multi-cycle datapath (reference figure)"></td>
<td width="50%"><img src="Multi-Cycle/simulation/01_alu_tb_waveform.png" alt="ALU testbench waveform"></td>
</tr>
<tr>
<td align="center"><sub>Datapath (a reference figure, not this exact design)</sub></td>
<td align="center"><sub>ALU testbench: add, subtract, carry, zero and AND</sub></td>
</tr>
</table>

## [Pipelined](Pipelined)

<table>
<tr>
<td width="50%"><img src="Pipelined/docs/datapath.png" alt="Pipelined datapath (reference figure)"></td>
<td width="50%"><img src="Pipelined/simulation/01_alu_tb_waveform.png" alt="ALU testbench waveform"></td>
</tr>
<tr>
<td align="center"><sub>Datapath (a reference figure, not this exact design)</sub></td>
<td align="center"><sub>ALU testbench: add with and without carry, AND, OR, move</sub></td>
</tr>
</table>

## Layout and running

Every folder has `src/`, `testbench/`, `simulation/` (ModelSim screenshots) and `docs/` (the specification and my report, translated from Persian). Compile `src/` with the testbench you want in ModelSim and simulate the top-level one; programs load from `program.hex`, so keep it in the working directory. Each folder's README has the details.

Mohammadhossein Moradli, bachelor's degree project work.
