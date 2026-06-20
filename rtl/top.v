module top(
    input clk,
    input reset,

    output NS_R,
    output NS_Y,
    output NS_G,

    output EW_R,
    output EW_Y,
    output EW_G
);

wire slow_clk;

clock_divider CD(
    .clk(clk),
    .reset(reset),
    .slow_clk(slow_clk)
);

traffic_controller TC(
    .clk(slow_clk),
    .reset(reset),

    .NS_R(NS_R),
    .NS_Y(NS_Y),
    .NS_G(NS_G),

    .EW_R(EW_R),
    .EW_Y(EW_Y),
    .EW_G(EW_G)
);

endmodule