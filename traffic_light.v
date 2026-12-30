`timescale 1ns / 1ps

module traffic_light_controller (
    input wire clk,       // System clock
    input wire rst,       // Synchronous reset active high
    output reg [2:0] ns_lights, // 3-bit output: [2]=Red, [1]=Yellow, [0]=Green
    output reg [2:0] ew_lights  // 3-bit output: [2]=Red, [1]=Yellow, [0]=Green
);

    // State Encoding using Parameters
    parameter NS_G_EW_R = 2'b00,
              NS_Y_EW_R = 2'b01,
              NS_R_EW_G = 2'b10,
              NS_R_EW_Y = 2'b11;

    // Timing Durations (Number of clock cycles)
    parameter GREEN_DURATION  = 4'd10;
    parameter YELLOW_DURATION = 4'd3;

    // Internal Registers for FSM State and Timer
    reg [1:0] current_state, next_state;
    reg [3:0] timer;

    // 1. Sequential Logic Block: State Transition and Timer
    always @(posedge clk) begin
        if (rst) begin
            current_state <= NS_G_EW_R; // Default safe state on reset
            timer         <= 4'd0;
        end else begin
            if (timer == 4'd0) begin
                current_state <= next_state;
                // Pre-load the timer for the next incoming state
                case (next_state)
                    NS_G_EW_R: timer <= GREEN_DURATION - 1;
                    NS_Y_EW_R: timer <= YELLOW_DURATION - 1;
                    NS_R_EW_G: timer <= GREEN_DURATION - 1;
                    NS_R_EW_Y: timer <= YELLOW_DURATION - 1;
                    default:   timer <= GREEN_DURATION - 1;
                endcase
            end else begin
                timer <= timer - 1; // Decrement counter
            end
        end
    end

    // 2. Combinational Logic Block: Next State Logic
    always @(*) begin
        case (current_state)
            NS_G_EW_R: next_state = NS_Y_EW_R;
            NS_Y_EW_R: next_state = NS_R_EW_G;
            NS_R_EW_G: next_state = NS_R_EW_Y;
            NS_R_EW_Y: next_state = NS_G_EW_R;
            default:   next_state = NS_G_EW_R;
        endcase
    end

    // 3. Combinational Logic Block: Output Decoder (Moore Outputs)
    always @(*) begin
        // Default assignment to avoid latches
        ns_lights = 3'b100; // Red
        ew_lights = 3'b100; // Red

        case (current_state)
            NS_G_EW_R: begin
                ns_lights = 3'b001; // Green
                ew_lights = 3'b100; // Red
            end
            NS_Y_EW_R: begin
                ns_lights = 3'b010; // Yellow
                ew_lights = 3'b100; // Red
            end
            NS_R_EW_G: begin
                ns_lights = 3'b100; // Red
                ew_lights = 3'b001; // Green
            end
            NS_R_EW_Y: begin
                ns_lights = 3'b100; // Red
                ew_lights = 3'b010; // Yellow
            end
        endcase
    end

endmodule
