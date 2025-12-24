module top;
  int p,q,r;
  function void sum(input int p,q, output int r);
    y=p+q;
  endfunction
  initial begin
    p=10;q=20;
    sum(p,q,r);
    $display("%0d + %0d = %0d",p,q,r);
  end
endmodule