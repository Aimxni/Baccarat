module datapath(input logic slow_clock, input logic fast_clock, input logic resetb,
                input logic load_pcard1, input logic load_pcard2, input logic load_pcard3,
                input logic load_dcard1, input logic load_dcard2, input logic load_dcard3,
                output logic [3:0] pcard3_out,
                output logic [3:0] pscore_out, output logic [3:0] dscore_out,
                output logic [6:0] HEX5, output logic [6:0] HEX4, output logic [6:0] HEX3,
                output logic [6:0] HEX2, output logic [6:0] HEX1, output logic [6:0] HEX0);

// The code describing your datapath will go here.  Your datapath 
// will hierarchically instantiate six card7seg blocks, two scorehand
// blocks, and a dealcard block.  The registers may either be instatiated
// or included as sequential always blocks directly in this file.
//
// Follow the block diagram in the Lab 1 handout closely as you write this code.
logic [3:0] pcard1, pcard2, pcard3;
logic [3:0] dcard1, dcard2, dcard3;
logic [3:0] dealt_card;

//Instatiation of the dealcard block
dealcard player_bank(.clock(fast_clock), .resetb(resetb), .new_card(dealt_card));


always_ff @(posedge slow_clock or negedge resetb) begin
    if(!resetb) begin
        pcard1 <= 4'b0000;
        pcard2 <= 4'b0000;
        pcard3 <= 4'b0000;
        dcard1 <= 4'b0000;
        dcard2 <= 4'b0000;
        dcard3 <= 4'b0000;
    end
    else begin
        if(load_pcard1) begin
            pcard1 = dealt_card;
        end
        if(load_pcard2) begin
            pcard2 = dealt_card;
        end
        if(load_pcard3) begin
            pcard3 = dealt_card;
        end
        if(load_dcard1) begin
            dcard1 = dealt_card;
        end
        if(load_dcard2) begin
            dcard2 = dealt_card;
        end
        if(load_dcard3) begin
            dcard3 = dealt_card;
        end
    end
end

assign pcard3_out = pcard3;

//Instantiation of the scorehand block for the player
scorehand player_score(.card1(pcard1), .card2(pcard2), .card3(pcard3), .total(pscore_out));

//Instantiation of the scorehand block for the dealer
scorehand dealer_score(.card1(dcard1), .card2(dcard2), .card3(dcard3), .total(dscore_out));

//Displays the player's cards on the 7 seg display
card7seg display_pcard1(.SW(pcard1), .HEX0(HEX0));
card7seg display_pcard2(.SW(pcard2), .HEX0(HEX1));
card7seg display_pcard3(.SW(pcard3), .HEX0(HEX2));

//Displays the dealers's cards on the 7 seg display
card7seg display_dcard1(.SW(dcard1), .HEX0(HEX3));
card7seg display_dcard2(.SW(dcard2), .HEX0(HEX4));
card7seg display_dcard3(.SW(dcard3), .HEX0(HEX5));

endmodule

