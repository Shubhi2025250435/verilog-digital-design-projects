
`timescale 1ns/1ps

module testbench;
reg a,b,c,d;
reg [1:0] sel;
wire Y;
integer i,j;
mux4x1 tb (a,b,c,d,sel,Y);
initial begin
    $dumpfile("simulation/mux.vcd");
    $dumpvars(0,testbench);
    $monitor("Time=%0t, a=%b, b=%b, c=%b, d=%b, sel=%b, Y=%b",
             $time,a,b,c,d,sel,Y);
    for(i=0; i<16; i=i+1) begin
        {a,b,c,d} = i;
        for(j=0; j<4; j=j+1)
        begin
        sel = j;
        #5;
        end
    end
    $display("Simulation completed!");
    $finish;

end
endmodule
