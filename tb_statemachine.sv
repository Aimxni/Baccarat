`define IDLE 4'b0000
`define LOAD_P1 4'b0001
`define LOAD_D1 4'b0010
`define LOAD_P2 4'b0011
`define LOAD_D2 4'b0100
`define END_GAME 4'b0101 //We compute the final score and declare who the winner is 
`define LOAD_P3 4'b0110
`define LOAD_D3 4'b0111
`define WAIT_SCORE 4'b1000

module tb_statemachine();

// Your testbench goes here. Make sure your tests exercise the entire design
// in the .sv file.  Note that in our tests the simulator will exit after
// 10,000 ticks (equivalent to "initial #10000 $finish();").
reg slow_clock;
reg resetb;
reg [3:0] pscore, dscore, pcard3;
reg [3:0] dcard3;

wire load_pcard1, load_pcard2, load_pcard3;
wire load_dcard1, load_dcard2, load_dcard3;
wire player_win_light, dealer_win_light;

reg err;

statemachine DUT(.slow_clock(slow_clock), .resetb(resetb), .pscore(pscore), .dscore(dscore), .pcard3(pcard3), .load_pcard1(load_pcard1), .load_pcard2(load_pcard2), .load_pcard3(load_pcard3), .load_dcard1(load_dcard1), .load_dcard2(load_dcard2), .load_dcard3(load_dcard3), .player_win_light(player_win_light), .dealer_win_light(dealer_win_light));

task autocheck;
input expected_playerwin;
input expected_dealerwin;
begin
     if (player_win_light !== expected_playerwin || dealer_win_light !== expected_dealerwin) begin
        $display("ERROR: pscore=%0d dscore=%0d pcard3=%0d dcard3 = %0d | got P=%b D=%b, expected P=%b D=%b",
                  pscore, dscore, pcard3, dcard3,
                  expected_playerwin, expected_dealerwin,
                  player_win_light, dealer_win_light);
        err = 1'b1;
    end
    else begin
        $display("SUCCESS: Player: %b, Dealer: %b", player_win_light, dealer_win_light);
    end
end
endtask

task check_state;
input [3:0] expected_state;
begin
    if(DUT.state !== expected_state)begin
        $display("ERROR: expected_state:%b, got state=%b", expected_state, DUT.state);
        err = 1'b1;
    end
    else begin
        $display("SUCCESS: state=%b", DUT.state);
    end
end
endtask

initial begin
    slow_clock = 1'b0;
    forever #5 slow_clock = ~slow_clock;
end

initial begin
    resetb = 1'b0;
    dscore = 4'd0;
    pscore = 4'd0;
    pcard3 = 4'd0;
    err = 1'b0;

    @(posedge slow_clock);
    resetb = 1'b1;

    //Walk through all the states
    @(posedge slow_clock) check_state(`IDLE);
    @(posedge slow_clock) check_state(`LOAD_P1);
    @(posedge slow_clock) check_state(`LOAD_D1);
    @(posedge slow_clock) check_state(`LOAD_P2);
    @(posedge slow_clock) check_state(`LOAD_D2);
    @(posedge slow_clock) check_state(`WAIT_SCORE);

    //Test One: Check if player and dealer both get a card
    pscore = 4'd4; dscore = 4'd5; pcard3 = 4'd6;
    @(posedge slow_clock) check_state(`LOAD_P3);
    @(posedge slow_clock) check_state(`LOAD_D3);

    //Test Two: Check for Natural (Player)
    pscore = 4'd9; dscore = 4'd5; pcard3 = 4'd0;
    @(posedge slow_clock) check_state(`LOAD_P3);
    @(posedge slow_clock) check_state(`LOAD_D3);
    @(posedge slow_clock) check_state(`END_GAME);
    autocheck(1'b1, 1'b0); // Player is supposed to win

    //Test Three: Check for Natural (Dealer)
    pscore = 4'd4; dscore = 4'd8; pcard3 = 4'd7;
    @(posedge slow_clock) check_state(`LOAD_P3);
    @(posedge slow_clock) check_state(`LOAD_D3);
    @(posedge slow_clock) check_state(`END_GAME);
    autocheck(1'b0, 1'b1); //Dealer is supposed to win

    pscore = 4'd3; dscore = 4'd7;
    @(posedge slow_clock) check_state(`LOAD_P3);
    @(posedge slow_clock) check_state(`LOAD_D3);

    if (~err)
      $display("All tests passed");
    else
      $display("Some tests FAILED");

    $stop;
  end

endmodule
