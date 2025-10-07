


module tb_card7seg();

// Your testbench goes here. Make sure your tests exercise the entire design
// in the .sv file.  Note that in our tests the simulator will exit after
// 10,000 ticks (equivalent to "initial #10000 $finish();").
reg [3:0] SW;
wire [6:0] HEX0;
reg err;

card7seg DUT(.SW(SW), .HEX0(HEX0));



task autocheck; 
    //parameters for the autocheck
    input[6:0] expected_output;
    begin

        // checking if the expected output does not match the current output
        if (HEX0 !== expected_output) begin
            $display("ERROR, expected output is %b, but present output = %b", expected_output,
            HEX0);
            err = 1'b1; 
        end
        
    end
endtask

initial begin 
    SW = 4'b0000;
    err = 1'b0;
    #10
    autocheck(7'b1111111);


    //Checking for 1 
    SW = 4'b0001;
    err = 1'b0;
    #10
    autocheck(7'b0001000);
    
    // Checking for 2
    SW = 4'b0010;
    #10
    autocheck(7'b0100100);

    // Checking for 3
    SW = 4'b0011;
    #10
    autocheck(7'b0110000);

    // Checking for 4
    SW = 4'b0100;
    #10
    autocheck(7'b0011001);

    // Checking for 5
    SW = 4'b0101;
    #10
    autocheck(7'b0010010);

    // Checking for 6
    SW = 4'b0110;
    #10
    autocheck(7'b0000010);

    // Checking for 7
    SW = 4'b0111;
    #10
    autocheck(7'b1111000);

    // Checking for 8
    SW = 4'b1000;
    #10
    autocheck(7'b0000000);


    // Checking for 9
    SW = 4'b1001;
    #10
    autocheck(7'b0010000);

    // Checking for 10
    SW = 4'b1010;
    #10
    autocheck(7'b1000000);

    // Checking for JACK
    SW = 4'b1011;
    #10
    autocheck(7'b1100001);

    // Checking for QUEEN
    SW = 4'b1100;
    #10
    autocheck(7'b0011000);

    // Checking for KING
    SW = 4'b1101;
    #10
    autocheck(7'b0001001);
    
    //Checking for 14
    SW = 4'b1110;
    #10
    autocheck(7'b1111111);
    
    //Checking for 15
    SW = 4'b1111;
    #10
    autocheck(7'b1111111);

    // Checking for any errors at the end
    if(~err) $display("PASSED");
    else $display("FAILED");
    $stop;
    
end
						
endmodule

