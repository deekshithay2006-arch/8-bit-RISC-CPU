module mux8_tb;
    reg  [7:0] A, B;
    reg        S;
    wire [7:0] Y;

    mux8 uut (
        .A(A),
        .B(B),
        .S(S),
        .Y(Y)
    );

    initial begin
        $dumpfile("mux8.vcd");
        $dumpvars(0, mux8_tb);

        $monitor("A=%b B=%b S=%b Y=%b", A, B, S, Y);
        A = 8'b00000101;
        B = 8'b00001010;
        S = 0;  #10;
        S = 1;  #10;
        $finish;
    end
endmodule