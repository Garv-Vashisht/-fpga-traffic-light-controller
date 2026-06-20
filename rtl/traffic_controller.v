module traffic_controller(
    input clk,
    input reset,

    output reg NS_R,
    output reg NS_Y,
    output reg NS_G,

    output reg EW_R,
    output reg EW_Y,
    output reg EW_G
);

reg [1:0] state;
reg [3:0] counter;

parameter NS_GREEN  = 2'b00;
parameter NS_YELLOW = 2'b01;
parameter EW_GREEN  = 2'b10;
parameter EW_YELLOW = 2'b11;

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        state <= NS_GREEN;
        counter <= 0;
    end
    else
    begin
        counter <= counter + 1;

        case(state)

        NS_GREEN:
        begin
            if(counter == 5)
            begin
                state <= NS_YELLOW;
                counter <= 0;
            end
        end

        NS_YELLOW:
        begin
            if(counter == 2)
            begin
                state <= EW_GREEN;
                counter <= 0;
            end
        end

        EW_GREEN:
        begin
            if(counter == 5)
            begin
                state <= EW_YELLOW;
                counter <= 0;
            end
        end

        EW_YELLOW:
        begin
            if(counter == 2)
            begin
                state <= NS_GREEN;
                counter <= 0;
            end
        end

        endcase
    end
end

always @(*)
begin

    NS_R = 0;
    NS_Y = 0;
    NS_G = 0;

    EW_R = 0;
    EW_Y = 0;
    EW_G = 0;

    case(state)

    NS_GREEN:
    begin
        NS_G = 1;
        EW_R = 1;
    end

    NS_YELLOW:
    begin
        NS_Y = 1;
        EW_R = 1;
    end

    EW_GREEN:
    begin
        NS_R = 1;
        EW_G = 1;
    end

    EW_YELLOW:
    begin
        NS_R = 1;
        EW_Y = 1;
    end

    endcase
end

endmodule