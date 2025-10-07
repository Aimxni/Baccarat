module scorehand(input logic [3:0] card1, input logic [3:0] card2, input logic [3:0] card3, output logic [3:0] total);
    logic [3:0] val1, val2, val3;
    logic [5:0] sum;

    always_comb begin
        val1 = (card1 >= 4'd1 && card1 <= 4'd9) ? card1: 4'd0;
        val2 = (card2 >= 4'd1 && card2 <= 4'd9) ? card2: 4'd0;
        val3 = (card3 >= 4'd1 && card3 <= 4'd9) ? card3: 4'd0;

        sum = val1 + val2 + val3;
        total = sum % 10;
    end
endmodule

