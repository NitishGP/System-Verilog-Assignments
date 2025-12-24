module top;
  
  integer g;
  int w;
  byte b;
  bit b1t;
  initial begin  
    $display("integer default %b and int is %b ", g, w);
    g = 4'b10xx;
    w = 4'b10xx; 
    $display("integer when ip = 4'b10xx is %0b and int is %0b ", g, w);
    $display("byte default %b and bit is %b ", b, b1t);
    b=10;
    b1t=10;
    $display("byte is %b and bit is %b ", b, b1t);
    
    g=-70+$urandom%20;
    w=-70+$urandom%20;
    $display("integer is %0d and int is %0d ", g, w);
  end
endmodule

