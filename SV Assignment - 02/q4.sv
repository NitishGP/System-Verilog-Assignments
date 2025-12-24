module top;
  int intA1[],intA2[],intA3[];
  int p,q,y;
  function int sum(input int p,q);
    sum=p+q;
  endfunction
  initial begin
    p=10;q=20;
    y=sum(p,q);
    $display("%0d + %0d = %0d",p,q,y);
    
    intA1=new[5];
    intA2=new[5];
    intA3=new[5];
    foreach(intA1[i])begin
      intA1[i]=$urandom%30; 
      intA2[i]=$urandom%30; 
      intA3[i]=sum(intA1[i],intA2[i]);
    end
    
    $display("%p  + %p  = %p ",intA1,intA2,intA3);
  end
endmodule

