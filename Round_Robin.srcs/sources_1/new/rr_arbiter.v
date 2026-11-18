`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.08.2026 13:15:23
// Design Name: 
// Module Name: rr_arbiter
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created

module rr_arbiter(
    input clk,
    input rst,
    input [3:0] req,
    output [3:0] grant

);
    wire [1:0] pointer;  // Internal Signals
    wire [1:0] winner;
    wire update;
    wire valid_grant;

    pointer_reg U1(  // Pointer Register
        .clk(clk),
        .rst(rst),
        .update(update),
        .granted_client(winner),
        .pointer(pointer)
    );

    priority_logic U2(  // Priority Logic
        .req(req),
        .pointer(pointer),
        .winner(winner),
        .valid_grant(valid_grant)
    );

    grant_logic U3(  // Grant Logic       
        .winner(winner),
        .valid_grant(valid_grant),
        .grant(grant),
        .update(update)
    );
endmodule
