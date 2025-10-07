`define IDLE 4'b0000
`define LOAD_P1 4'b0001
`define LOAD_D1 4'b0010
`define LOAD_P2 4'b0011
`define LOAD_D2 4'b0100
`define END_GAME 4'b0101 //We compute the final score and declare who the winner is 
`define LOAD_P3 4'b0110
`define LOAD_D3 4'b0111
`define WAIT_SCORE 4'b1000


module statemachine(input logic slow_clock, input logic resetb,
                    input logic [3:0] dscore, input logic [3:0] pscore, input logic [3:0] pcard3,
                    output logic load_pcard1, output logic load_pcard2, output logic load_pcard3,
                    output logic load_dcard1, output logic load_dcard2, output logic load_dcard3,
                    output logic player_win_light, output logic dealer_win_light);

logic [3:0] state;
logic [3:0] next_state;


always_ff @(posedge slow_clock) begin
    if(!resetb) begin
        state <= `IDLE;
    end
    else begin
        state <= next_state;
    end
end

always_comb begin
    next_state = state;
    case(state)
        `IDLE: begin
                next_state <= `LOAD_P1;
        end

        `LOAD_P1: begin
                next_state <= `LOAD_D1;
        end

        `LOAD_D1: begin
                next_state <= `LOAD_P2;
        end

        `LOAD_P2: begin
                next_state <= `LOAD_D2;
            end


        `LOAD_D2: begin
                next_state <= `WAIT_SCORE;
        end

        `WAIT_SCORE: begin
            if(pscore == 4'd8 || pscore == 4'd9 || dscore == 4'd8 || dscore == 4'd9) begin
                next_state <= `END_GAME;
            end
            else if(pscore == 4'd5 || pscore == 4'd4 || pscore == 4'd3 || pscore == 4'd2 || pscore == 4'd1 || pscore == 4'd0) begin
                next_state <= `LOAD_P3;
            end
            else if((pscore == 4'd6 || pscore == 4'd7) && (dscore == 4'd5 || dscore == 4'd4 || dscore == 4'd3 || dscore == 4'd2 || dscore == 4'd1 || dscore == 4'd0)) begin
                next_state <= `LOAD_D3;
            end

            else begin
                next_state <= `END_GAME;
            end
        end

    `LOAD_P3: begin
	 
        if(dscore == 4'd7) begin
            next_state <= `END_GAME;
        end
        
        else if(dscore == 4'd6 && (pcard3 == 4'd6 || pcard3 == 4'd7)) begin
                next_state <= `LOAD_D3;
            end
        else if(dscore == 4'd5 && (pcard3 == 4'd4 || pcard3 == 4'd5 || pcard3 == 4'd6 || pcard3 == 4'd7)) begin
                next_state <= `LOAD_D3;
            end
        else if(dscore == 4'd4 && (pcard3 == 4'd2 || pcard3 == 4'd3 || pcard3 == 4'd4 || pcard3 == 4'd5 || pcard3 == 4'd6 || pcard3 == 4'd7)) begin
                next_state <= `LOAD_D3;
            end
        else if(dscore == 4'd3 && (pcard3 != 4'd8)) begin
                next_state <= `LOAD_D3;
            end
		  else if(dscore == 4'd2 || dscore == 4'd1 || dscore == 4'd0)begin
					 next_state <= `LOAD_D3;
				end
		  
		  
        else begin
                 next_state <= `END_GAME;
        end
    end
	 
	 `LOAD_D3: begin
			next_state <= `END_GAME;
	 end
			
	 

    `END_GAME: begin
        next_state <= `END_GAME;
    end

        default: next_state <= `IDLE;
    endcase
    end


always_comb begin
        load_pcard1 = 1'b0;
        load_pcard2 = 1'b0;
        load_pcard3 = 1'b0;
        load_dcard1 = 1'b0;
        load_dcard2 = 1'b0;
        load_dcard3 = 1'b0;
        player_win_light = 1'b0;
        dealer_win_light = 1'b0;

    case(state)
        `LOAD_P1: begin
            load_pcard1 = 1'b1;
            load_pcard2 = 1'b0;
            load_pcard3 = 1'b0;
            load_dcard1 = 1'b0;
            load_dcard2 = 1'b0;
            load_dcard3 = 1'b0;
            player_win_light = 1'b0;
            dealer_win_light = 1'b0;
        end

        `LOAD_D1: begin
            load_dcard1 = 1'b1;
            load_pcard1 = 1'b0;
            load_pcard2 = 1'b0;
            load_pcard3 = 1'b0;
            load_dcard2 = 1'b0;
            load_dcard3 = 1'b0;
            player_win_light = 1'b0;
            dealer_win_light = 1'b0;
        end

        `LOAD_P2: begin
            load_pcard2 = 1'b1;
            load_pcard1 = 1'b0;
            load_pcard3 = 1'b0;
            load_dcard1 = 1'b0;
            load_dcard2 = 1'b0;
            load_dcard3 = 1'b0;
            player_win_light = 1'b0;
            dealer_win_light = 1'b0;
        end

        `LOAD_D2: begin
            load_dcard2 = 1'b1;
            load_pcard1 = 1'b0;
            load_pcard2 = 1'b0;
            load_pcard3 = 1'b0;
            load_dcard1 = 1'b0;
            load_dcard3 = 1'b0;
            player_win_light = 1'b0;
            dealer_win_light = 1'b0;
        end

        `LOAD_P3: begin
            load_pcard3 = 1'b1;
            load_pcard1 = 1'b0;
            load_pcard2 = 1'b0;
            load_dcard1 = 1'b0;
            load_dcard2 = 1'b0;
            load_dcard3 = 1'b0;
            player_win_light = 1'b0;
            dealer_win_light = 1'b0;
        end

        `LOAD_D3: begin
            load_dcard3 = 1'b1;
            load_pcard1 = 1'b0;
            load_pcard2 = 1'b0;
            load_pcard3 = 1'b0;
            load_dcard1 = 1'b0;
            load_dcard2 = 1'b0;
            player_win_light = 1'b0;
            dealer_win_light = 1'b0;
        end

        `END_GAME: begin
            if(pscore > dscore) begin
                player_win_light = 1'b1;
                dealer_win_light = 1'b0;
            end
            else if(dscore > pscore) begin
                player_win_light = 1'b0;
                dealer_win_light = 1'b1;
            end
            else begin
                player_win_light = 1'b1;
                dealer_win_light = 1'b1;
            end
        end
    endcase
end

endmodule

