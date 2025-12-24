//Arithematic:: Requires 2 operands, do arithematic operation

//Unary:: Requires 1 operand, give any info on some property of operand

module top;
  int a,b;
  
  initial begin
    a=17;b=19;
    
    $display("%0d + %0d = %0d", a, b, a+b);
    $display("%0d * %0d = %0d", a, b, a*b);
    $display("%0d ** %0d = %0d", a, b, a**b);
    
    $displayb("^ %0b = %0b", a, ^a); // even or odd ones are present
    $displayb("& %0b = %0b", a, &a); // at least 1 zero is present
    $displayb("| %0b = %0b", a, |a); // at least 1 one is present
  end
endmodule