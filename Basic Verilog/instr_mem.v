module instr_mem(
    input [7:0] addr,
    output [15:0] instr
);
reg [15:0] mem [0:15];
initial begin
   initial begin
    mem[0] = 16'b1000010000000101; // LDI R1, 5
    mem[1] = 16'b1000100000000011; // LDI R2, 3
    mem[2] = 16'b0000110110000000; // ADD R3, R1, R2
    mem[3] = 16'hD000;             // HALT (opcode 4'b1101)
end
    
    end
    assign instr = mem[addr[3:0]];
endmodule