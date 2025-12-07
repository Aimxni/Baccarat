module tb_task5();

    // Inputs
    reg CLOCK_50;
    reg [3:0] KEY;

    // Outputs
    wire [9:0] LEDR;
    wire [6:0] HEX5, HEX4, HEX3, HEX2, HEX1, HEX0;

    // Instantiate DUT
    task4 DUT(
        .CLOCK_50(CLOCK_50),
        .KEY(KEY),
        .LEDR(LEDR),
        .HEX5(HEX5),
        .HEX4(HEX4),
        .HEX3(HEX3),
        .HEX2(HEX2),
        .HEX1(HEX1),
        .HEX0(HEX0)
    );

    initial CLOCK_50 = 0;
    always #10 CLOCK_50 = ~CLOCK_50;

    // --- Task: step slow clock once
    task clockedge_change;
    begin
        KEY[0] = 0; #50;
        KEY[0] = 1; #50;
    end
    endtask

    // Task: check FSM state inside DUT
    task check_state;
        input [3:0] expected_state;
    begin
        if (DUT.sm.state !== expected_state) begin
            $display("expected %b, got %b",expected_state, DUT.sm.state);
        end else begin
            $display("state = %b", DUT.sm.state);
        end
    end
    endtask

    initial begin
        KEY = 4'b1111; // reset inactive, slow_clock high

        // Apply reset
        KEY[3] = 0; #40;
        KEY[3] = 1; #40;

     // Walk through states step by step
    check_state(4'b0000); clockedge_change(); // IDLE
    check_state(4'b0001); clockedge_change(); // LOAD_P1
    check_state(4'b0010); clockedge_change(); // LOAD_D1
    check_state(4'b0011); clockedge_change(); // LOAD_P2
    check_state(4'b0100); clockedge_change(); // LOAD_D2
    check_state(4'b1000); clockedge_change(); // WAIT_SCORE

        // From here, depending on scores, FSM may go to P3, D3, or END_GAME
        clockedge_change(); $display("Now in state = %b", DUT.sm.state);

        $display("LEDR = %b (pscore=%0d, dscore=%0d)",
                  LEDR, DUT.dp.pscore_out, DUT.dp.dscore_out);

        $stop;
    end

endmodule
