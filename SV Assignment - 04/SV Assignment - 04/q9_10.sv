module q9;
  integer arr[99];
  integer arr1[99];
  int val;
  bit flag;
  initial begin
    //q9
    for(int i=0;i<$size(arr);i++)begin
      val=$urandom_range(1,100);
      flag=0;
      for(int j=0;j<i;j++)begin
        if(arr[j]==val) flag=1;
      end
      if(!flag) arr[i]=val;
      else i--;
    end
    $display("%p",arr);
    
    $display("%p",arr[1:3]);//array indexing possible but only [small:big]
    
    
    //10
    foreach(arr1[i]) arr1[i]=$urandom_range(1,100);
    $display("%p",arr1);
  end
endmodule