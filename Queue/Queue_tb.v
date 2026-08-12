`timescale 1ns/1ps

module queue_tb;

    reg clk;
    reg reset;
    reg enqueue;
    reg dequeue;
    reg [3:0] data_in;

    wire [3:0] data_out;
    wire full;
    wire empty;

    // Instantiate Queue
    queue uut (
        .clk(clk),
        .reset(reset),
        .enqueue(enqueue),
        .dequeue(dequeue),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        clk = 0;
        reset = 1;
        enqueue = 0;
        dequeue = 0;
        data_in = 0;

        $display("--------------------------------------------");
        $display("             4-BIT QUEUE (FIFO)");
        $display("--------------------------------------------");
        $display(" Operation | Data | Data Out | Full | Empty");
        $display("--------------------------------------------");

        // Reset
        #10;
        reset = 0;

        // Enqueue 5
        data_in = 4'd5;
        enqueue = 1;
        #10;
        enqueue = 0;

        $display(" ENQUEUE   |  %2d  |    %2d    |  %b   |   %b",
                 data_in, data_out, full, empty);

        // Enqueue 9
        data_in = 4'd9;
        enqueue = 1;
        #10;
        enqueue = 0;

        $display(" ENQUEUE   |  %2d  |    %2d    |  %b   |   %b",
                 data_in, data_out, full, empty);

        // Enqueue 3
        data_in = 4'd3;
        enqueue = 1;
        #10;
        enqueue = 0;

        $display(" ENQUEUE   |  %2d  |    %2d    |  %b   |   %b",
                 data_in, data_out, full, empty);

        // Dequeue
        dequeue = 1;
        #10;
        dequeue = 0;

        $display(" DEQUEUE   |  --  |    %2d    |  %b   |   %b",
                 data_out, full, empty);

        // Dequeue
        dequeue = 1;
        #10;
        dequeue = 0;

        $display(" DEQUEUE   |  --  |    %2d    |  %b   |   %b",
                 data_out, full, empty);

        // Enqueue 12
        data_in = 4'd12;
        enqueue = 1;
        #10;
        enqueue = 0;

        $display(" ENQUEUE   |  %2d  |    %2d    |  %b   |   %b",
                 data_in, data_out, full, empty);

        // Dequeue
        dequeue = 1;
        #10;
        dequeue = 0;

        $display(" DEQUEUE   |  --  |    %2d    |  %b   |   %b",
                 data_out, full, empty);

        $display("--------------------------------------------");

        $finish;

    end

endmodule