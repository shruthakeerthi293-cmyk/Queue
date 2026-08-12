
---

# 2. `queue.v`

```verilog
module queue (
    input        clk,
    input        reset,
    input        enqueue,
    input        dequeue,
    input  [3:0] data_in,

    output reg [3:0] data_out,
    output            full,
    output            empty
);

    // 8 locations, each 4 bits wide
    reg [3:0] queue_mem [0:7];

    // Read and write pointers
    reg [3:0] read_ptr;
    reg [3:0] write_ptr;

    // Number of elements currently in queue
    reg [3:0] count;

    integer i;

    // Status flags
    assign empty = (count == 0);
    assign full  = (count == 8);

    always @(posedge clk) begin

        if (reset) begin

            read_ptr  = 0;
            write_ptr = 0;
            count     = 0;
            data_out  = 4'b0000;

            for (i = 0; i < 8; i = i + 1)
                queue_mem[i] = 4'b0000;

        end

        else begin

            // Enqueue operation
            if (enqueue && !full) begin

                queue_mem[write_ptr] = data_in;
                write_ptr = write_ptr + 1;
                count = count + 1;

            end

            // Dequeue operation
            else if (dequeue && !empty) begin

                data_out = queue_mem[read_ptr];
                read_ptr = read_ptr + 1;
                count = count - 1;

            end

        end

    end

endmodule