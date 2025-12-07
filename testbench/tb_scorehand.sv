module tb_scorehand();

reg [3:0] card1, card2, card3;
wire [3:0] total;
reg err;

scorehand DUT(.card1(card1), .card2(card2), .card3(card3), .total(total));

task autocheck;
input [3:0] expected_output;
begin
    if(total !== expected_output)begin
        $display("ERROR: cards = %d, %d, %d | expected total = %d, got %d", card1, card2, card3, expected_output, total);
        err = 1'b1;
    end
end
endtask

initial begin
    err = 1'b0;

    card1 = 4'd1;
    card2 = 4'd2;
    card3 = 4'd3;
    #10;
    autocheck(4'd6);

    card1 = 4'd3;
    card2 = 4'd5;
    card3 = 4'd6;
    #10;
    autocheck(4'd4);

    card1 = 4'd5;
    card2 = 4'd5;
    card3 = 4'd5;
    #10;
    autocheck(4'd4);

    if(~err)
    $display("All tests passed");
    else
    $display("Failed");

    $stop;
end


endmodule
