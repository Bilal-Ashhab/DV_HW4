interface mem_if(input logic clk);

    logic        write;
    logic        read;
    logic [7:0]  data_in;
    logic [15:0] address;
    logic [8:0]  data_out;

    clocking cb @(posedge clk);
        default input #1step output #1;
        output write;
        output read;
        output data_in;
        output address;
        input  data_out;
    endclocking

    modport DUT (
        input  clk,
        input  write,
        input  read,
        input  data_in,
        input  address,
        output data_out
    );

    modport TB (clocking cb);
    property no_read_write_same_time;
        @(posedge clk) not (read && write);
    endproperty

    CHK_NO_RD_WR_SAME_TIME: assert property (no_read_write_same_time)
        else $error("[%0t] ASSERTION FAILED: read and write asserted in the same transaction!", $time);

endinterface