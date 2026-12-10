module tb();
    reg reset,clk=0;
    wire [3:0] out;

    counter dut(
        .reset(reset)  ,
        .clk(clk),
        .out(out)
        );

    always begin
        clk =~clk;
        #50;
    end
    initial begin
        $dumpfile("dumpfile.vcd");
        $dumpvars(0,tb);
    end
    initial begin
        reset=1'b1;
        #100;
        reset=1'b0;
        #2000;
        $finish;

    end





endmodule