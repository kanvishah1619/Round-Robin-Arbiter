`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.08.2026 12:34:43
// Design Name: 
// Module Name: grant_logic
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created


module grant_logic(
    input [1:0] winner,
    input valid_grant,
    output reg [3:0] grant,
    output update
);

assign update = valid_grant;
always @(*) begin
    grant = 4'b0000;
    if(valid_grant) begin
        case(winner)
            2'd0 : grant = 4'b0001;
            2'd1 : grant = 4'b0010;
            2'd2 : grant = 4'b0100;
            2'd3 : grant = 4'b1000;
            default : grant = 4'b0000;
        endcase
    end
end
endmodule