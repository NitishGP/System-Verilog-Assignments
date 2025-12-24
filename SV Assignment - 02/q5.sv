module top;
  int a,b;  
  bit flag;
  function void compare(input int a,b, output bit flag);
    flag = (a==b) ? 1 : 0;
  endfunction
  initial begin
    a=10;b=20;
      compare(a,b,flag);
    $display("%0d == %0d = %0b",a,b,flag);
    
     a=10;b=10;
      compare(a,b,flag);
    $display("%0d == %0d = %0b",a,b,flag);
    
  end
    
endmodule