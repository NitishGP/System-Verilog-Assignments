// Write simple way(minimal hardware) to multiply a number by 4
// Do the same for dividing number of 

module q3;
  int a,b,op;
  function int multiply(input int a,b, output int op);
    int y,x;
    int i;
    begin
      y=$clog2(a)-1;
      x=0;
      i=1;
      while(a-(i<<y))begin
        x=x+b;
        a--;
      end
      return (b<<y)+x;
    end
  endfunction
   function int divide(input int a,b, output int op);
    int y;
    begin
      y=$clog2(b)-1;
      return (a>>y);
    end
  endfunction
  initial begin
    
    $display(multiply(9,9,op));
    $display(divide(11,9,op));
  end
endmodule