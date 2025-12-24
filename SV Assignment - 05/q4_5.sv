// Write an example to show the difference between >>= and >>>= operators?
// >>=  (unsigned shift)
// >>>=  (signed shift)

// Statement: “on an unsinged variable even if we do signed or unsigned shift, result is same”, write an example to prove this.

module q4_5;
  int a=-5;
  
  initial begin
    $display("%0d %0b",a,a);
    
    //Q4
    a>>=2;
    $display("right:::%0d %0b",a,a);
    a=-5;
    a>>>=2;
    $display("right:::%0d %0b",a,a);
    
    //Q5
    a=-5;
    a<<=2;
    $display("left:::%0d %0b",a,a);
    a=-5;
    a<<<=2;
    $display("left:::%0d %0b",a,a);
  end
endmodule