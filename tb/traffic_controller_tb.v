`timescale 1ns/1ps

module traffic_controller_tb;

reg clk;
reg reset;

wire NS_R;
wire NS_Y;
wire NS_G;

wire EW_R;
wire EW_Y;
wire EW_G;

traffic_controller DUT(
    .clk(clk),
    .reset(reset),

    .NS_R(NS_R),
    .NS_Y(NS_Y),
    .NS_G(NS_G),

    .EW_R(EW_R),
    .EW_Y(EW_Y),
    .EW_G(EW_G)
);

always #5 clk = ~clk;

initial
begin
    clk = 0;
    reset = 1;

    #20;
    reset = 0;

    #500;

    $finish;
end

initial
begin
    $dumpfile("traffic.vcd");
    $dumpvars(0,traffic_controller_tb);
end

endmodule