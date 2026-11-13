module cpu_top (
    input clk,
    input rst
);

    wire [7:0]  pc_out;
    wire [15:0] instr;
    wire [3:0]  opcode;
    wire [1:0]  rd, rs1, rs2;
    wire [7:0]  imm;
    wire        reg_write, use_imm;
    wire [2:0]  alu_op;

    wire [7:0]  r_data1, r_data2;   // values read from registers
    wire [7:0]  alu_result;         // ALU output
    wire [7:0]  write_data;         // what goes into the register
    wire        alu_zero, alu_carry;

    pc u_pc (
        .clk(clk), .rst(rst),
        .pc_out(pc_out)
    );

    instr_mem u_imem (
        .addr(pc_out),
        .instr(instr)
    );

    decoder u_dec (
        .instr(instr),
        .opcode(opcode), .rd(rd), .rs1(rs1), .rs2(rs2), .imm(imm)
    );

    controlunit u_ctrl (
        .opcode(opcode),
        .reg_write(reg_write), .use_imm(use_imm), .alu_op(alu_op)
    );

    regfile u_rf (
        .clk(clk), .rst(rst),
        .we(reg_write),
        .w_addr(rd),
        .w_data(write_data),
        .r_addr1(rs1), .r_addr2(rs2),
        .r_data1(r_data1), .r_data2(r_data2)
    );

    alu u_alu (
        .A(r_data1), .B(r_data2),
        .ALU_Sel(alu_op),
        .ALU_Out(alu_result),
        .CarryOut(alu_carry),
        .Zero(alu_zero)
    );

    mux8 u_mux (
        .A(alu_result),
        .B(imm),
        .S(use_imm),
        .Y(write_data)
    );

endmodule