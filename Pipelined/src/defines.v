`define WORD_LEN          8
`define ADDR_LEN          13
`define REG_FILE_ADDR_LEN 2

`define EXE_CMD_LEN        3
`define FORW_SEL_LEN       2

`define DI_LEN            5
`define FLAGS_LEN         3

`define DATA_MEM_SIZE     8192
`define INSTR_MEM_SIZE    8192
`define MEM_CELL_SIZE     8
`define REG_FILE_SIZE     4

`define AC0 2'b00
`define AC1 2'b01
`define AC2 2'b10
`define AC3 2'b11

`define OP_LDA            3'b000
`define OP_STA            3'b001
`define OP_ADA            3'b010
`define OP_ANA            3'b011

`define OP_MVR            4'b1000
`define OP_ADR            4'b1001
`define OP_ANR            4'b1010
`define OP_ORR            4'b1011

`define OP_JMP            3'b110
`define OP_LDI            3'b111

`define EXE_ADD   3'b000
`define EXE_AND   3'b001
`define EXE_OR    3'b010
`define EXE_MOV   3'b011
`define EXE_NOP   3'b111

`define COND_NONE         2'b00
`define COND_C            2'b01
`define COND_Z            2'b10
`define COND_N            2'b11