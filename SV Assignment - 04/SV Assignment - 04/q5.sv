module top;
  bit[3:0]bitA,bitB,bitC;
  
  initial begin
    bitA=4'b1011;
    bitB=4'b1001;
    
     bitC=bitA & bitB;
    $display("%0b & %0b = %0b",bitA,bitB,bitC);
     bitC=bitA | bitB;
    $display("%0b | %0b = %0b",bitA,bitB,bitC);
     bitC=bitA ^ bitB;
    $display("%0b ^ %0b = %0b",bitA,bitB,bitC);
    
    bitC= bitB[3:1];
    $display("%0b  %0b = %0b",bitA,bitB,bitC);

  // op
  // # 1011 & 1001 = 1001
  // # 1011 | 1001 = 1011
  // # 1011 ^ 1001 = 10
  // # 1011  1001 = 100 slicing[3:1] of bitB
  end
endmodule