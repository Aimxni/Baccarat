module tb_datapath();

// Your testbench goes here. Make sure your tests exercise the entire design
// in the .sv file.  Note that in our tests the simulator will exit after
// 10,000 ticks (equivalent to "initial #10000 $finish();").

reg slow_clock, fast_clock, resetb;
reg load_pcard1, load_pcard2, load_pcard3;
reg load_dcard1, load_dcard2, load_dcard3;
wire [3:0] pcard3_out;
wire [3:0] pscore_out, dscore_out;
wire [6:0] HEX5, HEX4, HEX3;
wire [6:0] HEX2, HEX1, HEX0; 

reg err;

 datapath DUT(.slow_clock(slow_clock), .fast_clock(fast_clock), .resetb(resetb),
                .load_pcard1(load_pcard1), .load_pcard2(load_pcard2), .load_pcard3(load_pcard3),
                .load_dcard1(load_dcard1), .load_dcard2(load_dcard2), .load_dcard3(load_dcard3),
                .pcard3_out(pcard3_out),
                .pscore_out(pscore_out), .dscore_out(dscore_out),
                .HEX5(HEX5), .HEX4(HEX4), .HEX3(HEX3),
                .HEX2(HEX2), .HEX1(HEX1), .HEX0(HEX0));


task autocheck; 
    //parameters for the autocheck
    input[3:0] expected_pcard3_out;
    input[3:0] expected_pscore_out, expected_dscore_out;
    input[6:0] expected_HEX0, expected_HEX1, expected_HEX2, expected_HEX3, expected_HEX4, expected_HEX5;

    begin
        
        // checking if the expected_pcard3_out output does not match the current pcard3_out
        if (pcard3_out !== expected_pcard3_out) begin
            $display("ERROR, expected_pcard3_out is %b, but present pcard3_out = %b", expected_pcard3_out,
            pcard3_out);
            err = 1'b1; 
        end
        
    end



    begin
        
        // checking if the expected_pscore_out output does not match the current pscore
        if (pscore_out !== expected_pscore_out) begin
            $display("ERROR, expected_pscore_out is %b, but present pscore_out = %b", expected_pscore_out,
            pscore_out);
            err = 1'b1; 
        end
        
    end




    begin
        
        // checking if the expected_dscore_out output does not match the current dscore
        if (dscore_out !== expected_dscore_out) begin
            $display("ERROR, expected_dscore_out is %b, but present dscore_out = %b", expected_dscore_out,
            dscore_out);
            err = 1'b1; 
        end
        
    end


    begin
        
        // checking if the expected_HEX5 output does not match the current HEX5
        if (HEX5 !== expected_HEX5) begin
            $display("ERROR, expected_HEX5 is %b, but present HEX5 = %b", expected_HEX5,
            HEX5);
            err = 1'b1; 
        end
        
    end

    begin
        
        // checking if the expected_HEX4 output does not match the current HEX4
        if (HEX4 !== expected_HEX4) begin
            $display("ERROR, expected_HEX4 is %b, but present HEX4 = %b", expected_HEX4,
            HEX4);
            err = 1'b1; 
        end
        
    end



    begin
        
        // checking if the expected_HEX3 output does not match the current HEX3
        if (HEX3 !== expected_HEX3) begin
            $display("ERROR, expected_HEX3 is %b, but present HEX3 = %b", expected_HEX3,
            HEX3);
            err = 1'b1; 
        end
        
    end

    begin
        
        // checking if the expected_HEX2 output does not match the current HEX2
        if (HEX2 !== expected_HEX2) begin
            $display("ERROR, expected_HEX2 is %b, but present HEX2 = %b", expected_HEX2,
            HEX2);
            err = 1'b1; 
        end
        
    end



    begin
        
        // checking if the expected_HEX1 output does not match the current HEX1
        if (HEX1 !== expected_HEX1) begin
            $display("ERROR, expected_HEX1 is %b, but present HEX1 = %b", expected_HEX1,
            HEX1);
            err = 1'b1; 
        end
        
    end
   
   
    begin
        
        // checking if the expected_HEX0 output does not match the current HEX0
        if (HEX0 !== expected_HEX0) begin
            $display("ERROR, expected_HEX0 is %b, but present HEX0 = %b", expected_HEX0,
            HEX0);
            err = 1'b1; 
        end
        
    end

endtask

initial begin
    fast_clock = 1'b0; #5;
    forever begin
        fast_clock = 1'b1; #5;
        fast_clock = 1'b0; #5;

    end

end

initial begin
  resetb = 1'b0; 

  load_pcard1 = 1'b0;
  load_pcard2 = 1'b0;
  load_pcard3 = 1'b0;

  load_dcard1 = 1'b0;
  load_dcard2 = 1'b0;
  load_dcard3 = 1'b0;

  slow_clock = 1'b1;

  err = 1'b0;
  
#5; //1

slow_clock = 1'b0;
resetb = 1'b0;

#5; //2 



load_pcard1 = 1'b1; 

#5; //3


// (pcard3_out, pscore_out, dscore_out, HEX5, HEX4,     HEX3,       HEX2,       HEX1,       HEX0)
 autocheck(4'd0, 4'd0, 4'd0, 7'b1111111, 7'b1111111, 7'b1111111, 7'b1111111, 7'b1111111, 7'b1111111);

 #5; 

 load_pcard2 = 1'b1; 

 #5; 

// (pcard3_out, pscore_out, dscore_out, HEX5, HEX4,     HEX3,       HEX2,       HEX1,       HEX0)
 autocheck(4'd0, 4'd0, 4'd0, 7'b1111111, 7'b1111111, 7'b1111111, 7'b1111111, 7'b1111111, 7'b1111111);


 load_pcard3 = 1'b1; 

#5;

 // (pcard3_out, pscore_out, dscore_out, HEX5, HEX4,     HEX3,       HEX2,       HEX1,       HEX0)
 autocheck(4'd0, 4'd0, 4'd0, 7'b1111111, 7'b1111111, 7'b1111111, 7'b1111111, 7'b1111111, 7'b1111111);


 if (~err)
      $display("All tests passed");
 else
      $display("Some tests FAILED");

$stop;

end


endmodule
