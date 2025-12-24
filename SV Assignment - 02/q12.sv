  module top;
    bit [7:0] b1t = -35;//unsigned 2state
    logic [7:0] log = -35;//unsigned 4state
  
  initial begin
    $display("%0d %b",b1t, b1t);
    $display("%0d %b",log, log);
  end
  
  
endmodule
