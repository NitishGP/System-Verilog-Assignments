module top;
  int intA[][];
  bit bitA[];
  bit[]bitA1; 
  //int[9:0]intA; Can't have packed array of unpacked type.
  bit[9:0]bitA2[];
  //logic[2:0]bit[3:0]; syntax error, unexpected "SystemVerilog keyword 'bit'
  //logic[]; //no var name
  
  initial begin
    bitA1=10;
    $display(bitA1); //10
  end
        
endmodule