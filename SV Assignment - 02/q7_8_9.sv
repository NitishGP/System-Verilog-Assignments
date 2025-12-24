module top;
  string str = "abc";
  real pi = 3.141564;
  int arr1[5]={1,2,3,4,5};
  string str1[5]={"a","d","c","b","e"};
  int arr2[3:0][3:0] = '{4{'{4,5,6,7}}};
  realtime t = $realtime;
  int i,j;
  initial begin
    $display("%0s",str);
    $display("%0f",pi);
    #10.4;
    $display("%0t",t);
    $display("%p",arr1);
    $display("%p",str1);
    $display("%p",arr2);
    $display("%d",arr2[2][3]);
    
    foreach(arr1[i])begin
      $write(" %0d",arr1[i]);
    end
    $display(" ");
    foreach(str1[i])begin
      
      $write(" %0s",str1[i]);
    end
    
    $display(" ");
    for(i=0;i<5;i++)begin
      
      for(j=0;j<5;j++)begin
        $write(" %0d ", arr2[i][j]);
    end
  end
  end
endmodule