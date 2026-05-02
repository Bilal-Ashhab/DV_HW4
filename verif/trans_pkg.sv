package trans_pkg;
    class Transaction;

        // Class variables
        rand bit [15:0] address;
        rand bit [7:0]  data_in;
             bit [8:0]  data_out;
             bit [8:0]  expected_data;
             bit        write;
             bit        read;

        static int error = 0;

        function new();
            // randomize address and data_in
            if (!this.randomize(address, data_in))
                $error("Transaction randomize failed");
            // compute expected data with even parity in MSB
            this.expected_data = {^data_in, data_in};
        endfunction

        function void print_data_out();
            $display("[%0t] data_out = 9'b%09b (0x%03h)", $time, data_out, data_out);
        endfunction

        static function void print_error();
            $display("[%0t] Total errors = %0d", $time, Transaction::error);
        endfunction

        function void check_data();
            if (expected_data !== data_out) begin
                $display("[%0t] MISMATCH: addr=0x%0h expected=0x%0h got=0x%0h",
                         $time, address, expected_data, data_out);
                error++;
            end
            else begin
                $display("[%0t] MATCH:    addr=0x%0h expected=0x%0h got=0x%0h",
                         $time, address, expected_data, data_out);
            end
        endfunction

        function Transaction copy();
            Transaction t = new();
            t.address       = this.address;
            t.data_in       = this.data_in;
            t.data_out      = this.data_out;
            t.expected_data = this.expected_data;
            t.write         = this.write;
            t.read          = this.read;
            return t;
        endfunction

    endclass

endpackage