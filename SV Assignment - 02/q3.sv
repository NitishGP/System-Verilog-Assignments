module top;
  int intA1[],intA2[],intA3[];
  int p,q,y;
  function void sum(input int p,q, output int y);
    y=p+q;
  endfunction
  initial begin
    intA1=new[5];
    intA2=new[5];
    intA3=new[5];
    foreach(intA1[i])begin
      intA1[i]=$urandom%30; 
      intA2[i]=$urandom%30; 
      sum(intA1[i],intA2[i],intA3[i]);
    end
    
    $display("%p  + %p  = %p ",intA1,intA2,intA3);
  end
endmodule