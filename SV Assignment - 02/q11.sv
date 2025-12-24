module top;
  
  int b;
  integer a;
  
  initial begin
    a=$urandom_range(10,20);
    b=$urandom_range(10,20);
    $display("%d %d",a,b);
    
    if(a==b) $display("a equals to b");
    else $display("a not equals to b");
    
    assert(a==b);
    assert(a!=b);
    //a not equals to b
//	  # ** Error: Assertion error.
  end
  
  
endmodul