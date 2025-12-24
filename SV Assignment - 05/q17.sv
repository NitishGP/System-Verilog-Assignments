// Operators:


module top;
  
  int a,b,c;
  byte Q[$];
  
  initial begin
    
// assignment_operator ::=

// = | += | -= | *= | /= | %= | &= | |= | ^= | <<= | >>= | <<<= | >>>=

 	a=3;
    $display("before::a=%0d b=%0d",a,b);
    
    b=a;
    $display("after b=a ::a=%0d b=%0d\n",a,b);
    
    
    $display("before::a=%0d ",a);
    a+=2;
    $display("after a+=2 ::a=%0d\n ",a);
    
    $display("before::a=%0d ",a);
    a-=4;
    $display("after a-=4::a=%0d\n ",a);
    
    $display("before::a=%0d ",a);
    a*=3;
    $display("after a*=3 ::a=%0d\n ",a);
    
    $display("before::a=%0d ",a);
    a/=2;
    $display("after a/=2 ::a=%0d\n ",a);
    
    $display("before::a=%0d ",a);
    a%=3;
    $display("after modulo ::a=%0d\n ",a);
    
    $display("before::a=%0d ",a);
    a&=3;
    $display("after a&=3 ::a=%0d\n ",a);

    $display("before::a=%0d ",a);
    a|=2;
    $display("after a|=2 ::a=%0d\n ",a);
    
    $display("before::a=%0d ",a);
    a^=9;
    $display("after a^=9 ::a=%0d\n ",a);
	
    a=-3;
    $display("before::a=%0d ",a);
    a<<=2;
    $display("after a<<=2 ::a=%0d\n ",a);
	
    a=-3;
    $display("before::a=%0d ",a);
    a>>=2;
    $display("after a>>=2 ::a=%0d\n ",a);
	
    a=-3;
    $display("before::a=%0d ",a);
    a<<<=2;
    $display("after a<<<=2 ::a=%0d\n ",a);
	
    a=-3;
    $display("before::a=%0d ",a);
    a>>>=2;
    $display("after a>>>=2 ::a=%0d\n ",a);

// conditional_expression ::=

// cond_predicate ? { attribute_instance } expression : expression
	
    b = (a==3) ? 4 : 5 ;
    $display("b = (a==3) ? 4 : 5 ::: b if a=%0d is %0d",a,b);

    a=3;
    b = (a==3) ? 4 : 5 ;
    $display("b = (a==3) ? 4 : 5 ::: b if a=%0d is %0d\n",a,b);

// unary_operator ::=

// + | - | ! | ~ | & | ~& | | | ~| | ^ | ~^ | ^~

    
    $displayb("a=%0b +a=%0b\n",a,+a);
    $displayb("a=%0b -a=%0b\n",a,-a);
    $displayb("a=%0b !a=%0b\n",a,!a);
    $displayb("a=%0b ~a=%0b\n",a,~a);
    $displayb("a=%0b &a=%0b\n",a,&a);
    $displayb("a=%0b ~&a=%0b\n",a,~&a);
    $displayb("a=%0b |a=%0b\n",a,|a);
    $displayb("a=%0b ~|a=%0b\n",a,~|a);
    $displayb("a=%0b ^a=%0b\n",a,^a);
    $displayb("a=%0b ~^a=%0b\n",a,~^a);
    $displayb("a=%0b ^~a=%0b\n",a,^~a);
    

// binary_operator ::=

// + | - | * | / | % | == | != | === | !== | ==? | !=? | && | || | **

// | < | <= | > | >= | & | | | ^ | ^~ | ~^ | >> | << | >>> | <<<

	
    a=5;
    b=7;
    c= a + b;
    $display("%0d + %0d = %0d ",a,b,c);
    
	a=5;
    b=7;
    c= a - b;
    $display("%0d - %0d = %0d ",a,b,c);
    
    a=5;
    b=7;
    c= a * b;
    $display("%0d * %0d = %0d ",a,b,c);
        
    a=5;
    b=7;
    c= a / b;
    $display("%0d / %0d = %0d ",a,b,c);   
    
    a=5;
    b=7;
    c= a % b;
    $display("%0d mod %0d = %0d ",a,b,c);   
    
    a=5;
    b=7;
    c= a ==b;
    $display("%0d ==%0d = %0d ",a,b,c);  
    
   
    a=5;
    b=7;
    c= a !=b;
    $display("%0d !=%0d = %0d ",a,b,c);    
    
    a=5;
    b=7;
    c= a===b;
    $display("%0d===%0d = %0d ",a,b,c);   
    
    a=5;
    b=7;
    c= a!==b;
    $display("%0d!==%0d = %0d ",a,b,c);  
    
    a=5;
    b=7;
    c= a==?b;
    $display("%0d==?%0d = %0d ",a,b,c);   
    
    a=5;
    b=7;
    c= a!=?b;
    $display("%0d!=?%0d = %0d ",a,b,c);
        
    a=5;
    b=7;
    c= a &&b;
    $display("%0d && %0d = %0d ",a,b,c);
        
    a=5;
    b=7;
    c= a ||b;
    $display("%0d || %0d = %0d ",a,b,c);
        
    a=5;
    b=7;
    c= a **b;
    $display("%0d **%0d = %0d ",a,b,c);
        
    a=5;
    b=7;
    c= a < b;
    $display("%0d < %0d = %0d ",a,b,c);
        
    a=5;
    b=7;
    c= a <=b;
    $display("%0d <=%0d = %0d ",a,b,c);
        
    a=5;
    b=7;
    c= a > b;
    $display("%0d >=%0d = %0d ",a,b,c);
        
    a=5;
    b=7;
    c= a & b;
    $display("%0d & %0d = %0d ",a,b,c);
        
    a=5;
    b=7;
    c= a | b;
    $display("%0d | %0d = %0d ",a,b,c);
        
    a=5;
    b=7;
    c= a ^ b;
    $display("%0d ^ %0d = %0d ",a,b,c);
        
    a=5;
    b=7;
    c= a ^~b;
    $display("%0d ^~%0d = %0d ",a,b,c);
        
    a=5;
    b=7;
    c= a ~^b;
    $display("%0d ~^%0d = %0d ",a,b,c);
        
    a=5;
    b=7;
    c= a >>b;
    $display("%0d >>%0d = %0d ",a,b,c);
        
    a=5;
    b=7;
    c= a <<b;
    $display("%0d <<%0d = %0d ",a,b,c);
        
    a=5;
    b=7;
    c= a>>>b;
    $display("%0d>>>%0d = %0d ",a,b,c);
        
    a=5;
    b=7;
    c= a<<<b;
    $display("%0d<<<%0d = %0d ",a,b,c);
        
// inc_or_dec_operator ::= ++ | --

    $display("post:: a:%0d a++:%0d a--:%0d a:%0d",a,a++,a--,a);
    $display("pre::  a:%0d ++a:%0d --a:%0d a:%0d\n",a,++a,--a,a);

// stream_operator ::= >> | <
    a=32'h6ab891dd;
    Q={<<byte{a}};
    $displayh("<< : %p",Q);
    
    Q.delete();
    Q={>>byte{a}};
    $displayh(">> : %p",Q);
  end
 endmodule