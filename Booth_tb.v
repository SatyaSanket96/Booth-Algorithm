module tb;
  reg clk,load;
  reg signed [3:0] M,Q;
  wire signed [7:0] A;
  
  Booth dut(clk,load,M,Q,A); 
  
  initial clk = 0;
  always #1 clk = ~clk;
  
  initial begin
    $dumpfile("dump.vcd");        
    $dumpvars(0,tb);
  end
  
  initial begin
    $display("Time | M  |  Q |  Ans");
    $display("------------------------");
    load=1; M = 6; Q = -5; #1 load=0; #9;
    $display("%4t | %d | %d | %d", $time, M, Q, A);
 
    load=1; M = -6; Q = -5; #1 load=0; #9;
    $display("%4t | %d | %d | %d", $time, M, Q, A);
    
    load=1; M = -4; Q = 4; #1 load=0; #9;
    $display("%4t | %d | %d | %d", $time, M, Q, A);
    
    load=1; M = 8; Q = 8; #1 load=0; #9;
    $display("%4t | %d | %d | %d", $time, M, Q, A);
    $finish;
  end
endmodule 