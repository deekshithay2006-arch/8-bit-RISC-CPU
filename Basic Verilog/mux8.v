module mux8 (
    input  [7:0] A,
    input  [7:0] B,
    input        S,
    output [7:0] Y
);
    assign Y = S ? B : A;// when S = 0, Y is A.  When S = 1, Y is B.
endmodule