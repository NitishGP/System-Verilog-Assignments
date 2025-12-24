module top;
  int intDA1[];
  int intDA2[];
  initial begin
    intDA1=new[6];
    intDA2=new[6];
    
    for(int i=1;i<=5;i++) intDA1[i]=i;
    for(int i=5;i>=1;i--) intDA2[i]=i;
    
    $display("%p \n %p",intDA1,intDA2);
  end
endmodule