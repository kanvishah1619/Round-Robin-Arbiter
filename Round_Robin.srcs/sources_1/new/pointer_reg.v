`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.08.2026 12:12:01
// Design Name: 
// Module Name: pointer_reg
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created

// Description : Stores the current Round Robin pointer

module pointer_reg(
    input clk,
    input rst,
    input update,                 // Update pointer after grant
    input [1:0] granted_client,   // Client that received grant
    output reg [1:0] pointer      // Current starting priority
);

always @(posedge clk or posedge rst) begin
    if (rst)
        pointer <= 2'd0;
    else if (update) begin
        case(granted_client)
            2'd0 : pointer <= 2'd1;
            2'd1 : pointer <= 2'd2;
            2'd2 : pointer <= 2'd3;
            2'd3 : pointer <= 2'd0;
            default : pointer <= pointer;
        endcase
    end
  else begin
    pointer <= pointer;
  end
 end
endmodule
