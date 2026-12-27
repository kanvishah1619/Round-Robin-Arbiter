`timescale 1ns / 1ps

module tb_rr_arbiter;
    reg        clk = 0;
    reg        rst;
    reg  [3:0] req;
    wire [3:0] grant;

    integer errors = 0;
    integer ptr = 0;          // reference model of the priority pointer
    integer i;

    rr_arbiter DUT (.clk(clk), .rst(rst), .req(req), .grant(grant));

    always #6.25 clk = ~clk;  // 80 MHz, same as the XDC

    // Drive on the falling edge, check just before the next rising edge
    task step(input [3:0] r);
        integer k, c, win;
        reg [3:0] expected;
        begin
            @(negedge clk);
            req = r;
            #4;
            win = -1;
            for (k = 0; k < 4; k = k + 1) begin
                c = (ptr + k) % 4;
                if (win < 0 && r[c]) win = c;
            end
            expected = (win < 0) ? 4'b0000 : (4'b0001 << win);
            if (grant !== expected) begin
                errors = errors + 1;
                $display("FAIL t=%0t req=%b grant=%b expected=%b",
                         $time, r, grant, expected);
            end
            @(posedge clk);
            if (win >= 0) ptr = (win + 1) % 4;
        end
    endtask

    initial begin
        rst = 1;
        req = 4'b0000;
        #120;                 // longer than the 100 ns global reset in timing simulation
        @(negedge clk) rst = 0;

        for (i = 0; i < 4; i = i + 1) repeat (2) step(4'b0001 << i);
        repeat (12) step(4'b1111);
        repeat (12) step(4'b1010);
        repeat (12) step(4'b0101);
        repeat (4)  step(4'b0000);
        for (i = 0; i < 500; i = i + 1) step($random);

        // Reset in the middle of operation must return the pointer to client 0
        step(4'b0010);
        @(negedge clk) begin rst = 1; req = 4'b0000; end
        @(negedge clk) rst = 0;
        ptr = 0;
        step(4'b1111);

        if (errors == 0) $display("TEST PASSED");
        else             $display("TEST FAILED: %0d errors", errors);
        $finish;
    end
endmodule
