// Conditional operator
// Value1 = (logical_condition) ? if true : if false;
// Declare multiple integers (a to l), write a conditional expression similar to below
// a = (b == c) ? d : (e==60) ? g : (h==40) ? i : (j==b) : k : l;
// check the value of a with what we expect using assert
// Implement above expression using if condition

module cond;
  int a,b,c,d,e,f,g,h,i,j,k,l;
  
  initial begin
    b=10;
    c=37;
    d=65;
    e=27;
    f=84;
    g=11;
    h=54;
    i=09;
    j=37;
    k=55;
    l=65;
    a = (b == c) ? d : ((e==60) ? g : ((h==40) ? i : ((j==b) : k : l)));
    assert(a==65);
    
    if(b==c) a=d;
    else if(e==60) a=g;
    else if(h==40) a=i;
    else if(j==b) a=k;
    else a=l;
    
    $display(a);
    
  end
endmodule