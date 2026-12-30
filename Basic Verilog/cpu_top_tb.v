`timescale 1ns / 1ps

module cpu_top_tb;
    reg clk, rst;

    cpu_top uut (
        .clk(clk),
        .rst(rst)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("cpu_top.vcd");
        $dumpvars(0, cpu_top_tb);

        $monitor("t=%0t pc=%d instr=%b we=%b rd=%b write_data=%d",
                 $time, uut.pc_out, uut.instr, uut.reg_write, uut.rd, uut.write_data);

        clk = 0;
        rst = 1;
        #12 rst = 0;
        #28;            // run until time 40, then stop
        $finish;
    end
endmodule