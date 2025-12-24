module top;
  int arr1[4:0];
  int arr2[1:5];
  int arr3[-2:2];
  int arr4[5:1];
  
  initial begin
    foreach(arr1[i]) arr1[i]=$urandom%30;
    
    arr2=arr1;
    
    foreach(arr1[i]) $write("%0d : %0d\n",i,arr1[i]);
    $display("");
    foreach(arr2[j]) $write("%0d : %0d\n",j,arr2[j]);
    
    $display("");
    $display("");
    arr3=arr1;
    arr4=arr3;
    
    foreach(arr3[i]) $write("%0d : %0d\n",i,arr3[i]);
    $display("");
    foreach(arr4[j]) $write("%0d : %0d\n",j,arr4[j]);
  end
endmodule 