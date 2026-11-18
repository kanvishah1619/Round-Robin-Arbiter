`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.08.2026 13:27:00
// Design Name: 
// Module Name: tb_rr_arbiter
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
// 

module tb_rr_arbiter;
    reg clk;
    reg rst;
    reg [3:0] req;
    wire [3:0] grant;

    rr_arbiter DUT (.clk(clk),.rst(rst),.req(req),.grant(grant) );

    
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
  
    initial begin    
        rst = 1;
        req = 4'b0000;

        // Hold reset for two clock cycles
        repeat(2) @(posedge clk);
        rst = 0;
        @(posedge clk);  
        req = 4'b0001;  // Test 1 : Client 0 requests
        repeat(2) @(posedge clk);

        req = 4'b0010;  // Test 2 : Client 1 requests
        repeat(2) @(posedge clk);

        req = 4'b0100;  // Test 3 : Client 2 requests
        repeat(2) @(posedge clk);

        req = 4'b1000;  // Test 4 : Client 3 requests
        repeat(2) @(posedge clk);

        req = 4'b1111;   // Test 5 : All clients request
        repeat(12) @(posedge clk);

        req = 4'b1010;  // Test 6 : Clients 1 and 3 request
        repeat(12) @(posedge clk);

        req = 4'b0101;    // Test 7 : Clients 0 and 2 request
        repeat(12) @(posedge clk);
        
        req = 4'b0000;  // Test 8 : No requests
        repeat(4) @(posedge clk);
        $finish;
    end
endmodule
