`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.08.2026 12:24:08
// Design Name: 
// Module Name: priority_logic
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:

module priority_logic(
    input [3:0] req,
    input [1:0] pointer,
    output reg [1:0] winner,
    output reg valid_grant
);

always @(*) begin
    // Default values
    winner = 2'd0;
    valid_grant = 1'b0;

    case(pointer)
        2'd0: begin  // Start searching from Client0
            if(req[0]) begin
                winner = 2'd0;
                valid_grant = 1'b1;
            end
            else if(req[1]) begin
                winner = 2'd1;
                valid_grant = 1'b1;
            end
            else if(req[2]) begin
                winner = 2'd2;
                valid_grant = 1'b1;
            end
            else if(req[3]) begin
                winner = 2'd3;
                valid_grant = 1'b1;
            end
        end
  
        2'd1: begin  // Start searching from Client1
            if(req[1]) begin
                winner = 2'd1;
                valid_grant = 1'b1;
            end
            else if(req[2]) begin
                winner = 2'd2;
                valid_grant = 1'b1;
            end
            else if(req[3]) begin
                winner = 2'd3;
                valid_grant = 1'b1;
            end
            else if(req[0]) begin
                winner = 2'd0;
                valid_grant = 1'b1;
            end
        end
       
        2'd2: begin // Start searching from Client2
            if(req[2]) begin
                winner = 2'd2;
                valid_grant = 1'b1;
            end
            else if(req[3]) begin
                winner = 2'd3;
                valid_grant = 1'b1;
            end
            else if(req[0]) begin
                winner = 2'd0;
                valid_grant = 1'b1;
            end
            else if(req[1]) begin
                winner = 2'd1;
                valid_grant = 1'b1;
            end

        end

        // Start searching from Client3
        2'd3: begin

            if(req[3]) begin
                winner = 2'd3;
                valid_grant = 1'b1;
            end
            else if(req[0]) begin
                winner = 2'd0;
                valid_grant = 1'b1;
            end
            else if(req[1]) begin
                winner = 2'd1;
                valid_grant = 1'b1;
            end
            else if(req[2]) begin
                winner = 2'd2;
                valid_grant = 1'b1;
            end
        end
    endcase
 end
endmodule