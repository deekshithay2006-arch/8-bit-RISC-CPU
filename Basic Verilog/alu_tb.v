`timescale 1ns / 1ps

module tb_alu;

    // 1. Testbench Signals (Inputs become 'reg', Outputs become 'wire')
    reg  [7:0] A;
    reg  [7:0] B;
    reg  [2:0] ALU_Sel;
    wire [7:0] ALU_Out;
    wire CarryOut;
    wire Zero;

    // 2. Unit Under Test
    alu uut (
        .A(A),
        .B(B),
        .ALU_Sel(ALU_Sel),
        .ALU_Out(ALU_Out),
        .CarryOut(CarryOut),
        .Zero(Zero)
    );

    // 3. Apply Test Inputs Sequentially
    initial begin
        // Setup GTKWave dump file
        $dumpfile("alu_test.vcd");
        $dumpvars(0, tb_alu);

        // Test 1: ADD (10 + 20 = 30 -> 8'h1E)
        A = 8'd10; B = 8'd20; ALU_Sel = 3'b000; #10;

        // Test 2: SUB (20 - 10 = 10 -> 8'h0A)
        A = 8'd20; B = 8'd10; ALU_Sel = 3'b001; #10;

        // Test 3: ZERO FLAG CHECK using SUB (5 - 5 = 0 -> Zero = 1)
        A = 8'd5;  B = 8'd5;  ALU_Sel = 3'b001; #10;

        // Test 4: AND (5 & 5 = 5 -> 8'h05)
        A = 8'd5;  B = 8'd5;  ALU_Sel = 3'b010; #10;

        // Test 5: OR (3 | 4 = 7 -> 8'h07)
        A = 8'd3;  B = 8'd4;  ALU_Sel = 3'b011; #10;

        // Test 6: XOR (6 ^ 3 = 5 -> 8'h05)  <-- distinct inputs so transition shows clearly
        A = 8'd6;  B = 8'd3;  ALU_Sel = 3'b100; #10;

        // Test 7: NOT (~3 = 8'hFC)
        A = 8'd3;  B = 8'd0;  ALU_Sel = 3'b101; #10;

        // Test 8: SHL (3 << 1 = 6 -> 8'h06)
        A = 8'd3;  B = 8'd0;  ALU_Sel = 3'b110; #10;

        // Test 9: SHR (3 >> 1 = 1 -> 8'h01)
        A = 8'd3;  B = 8'd0;  ALU_Sel = 3'b111; #10;

        

        $display("Simulation Finished!");
        $finish; // Stop simulation
    end

endmodule