module controlunit (
    input  [3:0] opcode,
    output reg   reg_write,
    output reg   use_imm,
    output reg [2:0] alu_op
);
    always @(*) begin
        reg_write = 1'b0;
        use_imm   = 1'b0;
        alu_op    = 3'b000;

        case (opcode)
            4'b0000, // ADD
            4'b0001, // SUB
            4'b0010, // AND
            4'b0011, // OR
            4'b0100, // XOR
            4'b0101, // NOT
            4'b0110, // SHL
            4'b0111: begin // SHR
                reg_write = 1'b1;
                use_imm   = 1'b0;
                alu_op    = opcode[2:0];
            end
            4'b1000: begin // LDI
                reg_write = 1'b1;
                use_imm   = 1'b1;
                alu_op    = 3'b000;
            end
            4'b1101: begin // HALT (no register write)
                reg_write = 1'b0;
                use_imm   = 1'b0;
                alu_op    = 3'b000;
            end
            default: begin
                reg_write = 1'b0;
                use_imm   = 1'b0;
                alu_op    = 3'b000;
            end
        endcase
    end
endmodule