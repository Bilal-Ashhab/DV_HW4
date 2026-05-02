program test(mem_if.TB mif);

    import trans_pkg::*;

    // Queues
    Transaction gen_q[$];     // generated transactions waiting to be driven
    Transaction mon_q[$];     // transactions waiting to be sampled/checked
    int         sample_q[$];  // signal from driver -> monitor: "sample now"

    // Number of transactions to run
    localparam int NUM_TRANS = 20;

    task generator();
        Transaction t;
        for (int i = 0; i < NUM_TRANS; i++) begin
            t = new();
            $display("[%0t] GEN:      addr=0x%04h data_in=0x%02h",
                     $time, t.address, t.data_in);
            gen_q.push_back(t);
            // small delay so the driver can process between generations
            @(mif.cb);
        end
    endtask

    task driver();
        Transaction t, t_copy;
        int driven_count = 0;
        while (driven_count < NUM_TRANS) begin
            wait (gen_q.size() > 0);
            t = gen_q.pop_front();

            // -------- WRITE phase --------
            mif.cb.write   <= 1'b1;
            mif.cb.read    <= 1'b0;
            mif.cb.address <= t.address;
            mif.cb.data_in <= t.data_in;
            @(mif.cb);

            // -------- READ phase --------
            mif.cb.write   <= 1'b0;
            mif.cb.read    <= 1'b1;
            mif.cb.address <= t.address;
            @(mif.cb);

            // -------- IDLE --------
            mif.cb.write <= 1'b0;
            mif.cb.read  <= 1'b0;

            // Push a deep copy to the monitor queue and signal it to sample.
            t_copy = t.copy();
            mon_q.push_back(t_copy);
            sample_q.push_back(driven_count);

            driven_count++;
        end
    endtask
    task monitor();
        int collected = 0;
        int idx;
        while (collected < NUM_TRANS) begin
            wait (sample_q.size() > 0);
            idx = sample_q.pop_front();
            // wait one cycle so synchronous read data is valid at cb
            @(mif.cb);
            mon_q[idx].data_out = mif.cb.data_out;
            collected++;
        end
    endtask

    task checker();
        Transaction t;
        int checked = 0;
        while (checked < NUM_TRANS) begin
            wait (mon_q.size() > checked);
            @(mif.cb);
            @(mif.cb);
            t = mon_q[checked];
            t.print_data_out();
            t.check_data();
            checked++;
        end
    endtask

    initial begin
        $display("=========================================================");
        $display(" HW#4 - Memory Testbench Starting");
        $display("=========================================================");

        // Initialize signals
        mif.cb.write   <= 1'b0;
        mif.cb.read    <= 1'b0;
        mif.cb.address <= '0;
        mif.cb.data_in <= '0;
        @(mif.cb);

        // Run all tasks in parallel
        fork
            generator();
            driver();
            monitor();
            checker();
        join

        // Print final error count
        Transaction::print_error();

        $display("=========================================================");
        if (Transaction::error == 0)
            $display(" TEST PASSED");
        else
            $display(" TEST FAILED with %0d errors", Transaction::error);
        $display("=========================================================");
        $finish;
    end

endprogram