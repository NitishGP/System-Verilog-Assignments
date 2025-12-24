// Equality operators
// Write an example to explain difference between ‘==’ and ‘===’ operators.
// ==  : output can be 0,1,x
// === : output can only 0 or 1


// Output of equality and wild card equality operators, won’t be ‘x’ by default (i.e any of them ‘x’). Tool gets all possible values with ‘x’ and ‘z’ being taken as 0 and 1. Then it does comparison.
// if there is not common value, output will be ‘0’
// If there is a common value, output will be ‘x’
// Write an example to prove above behavior

module top;
  logic[3:0]a,b;
  
  initial begin
    
    //Q-7
    a=4'b1010;
    b=4'b1001;
    $displayb("a==b::%0b %0b %0b ",a ,b ,a==b);
    
    a=4'b1010;
    b=4'b1001;
    $displayb("a===b %0b %0b %0b ",a,b,a===b);
    
    a=4'b10x0;
    b=4'b10x0;
    $display("a==b:: %0b %0b %0b ",a,b,a==b);
    
    a=4'b10x0;
    b=4'b10x0;
    $display("a===b %0b %0b %0b ",a,b,a===b);
    
    //Q-8
      a=4'b1010;
    b=4'b10z0;
    $display("a===b %0b %0b %0b ",a,b,a===b);
    
      a=4'b1010;
    b=4'b10z0;  //Only RHS can have unknown value
    $display("a==?b %0b %0b %0b ",a,b,a==?b);
  end
endmodule