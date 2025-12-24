module top;
  int intA1[],intA2[];
  int a,b;  
  bit flag;
  function bit compare(input int a,b);
    compare = (a==b) ? 1 : 0;
  endfunction
  initial begin
    a=10;b=20;
      flag=compare(a,b);
    $display("%0d == %0d = %0b",a,b,flag);
    
     a=10;b=10;
      flag=compare(a,b);
    $display("%0d == %0d = %0b",a,b,flag);
    
    intA1=new[5];
    intA2=new[5];
    foreach(intA1[i])begin
      intA1[i]=$urandom%30; 
      intA2[i]=$urandom%30; 
      flag=compare(intA1[i],intA2[i]);
      $display("%0d == %0d = %b", intA1[i], intA2[i],flag);
    end
  end
endmodule

