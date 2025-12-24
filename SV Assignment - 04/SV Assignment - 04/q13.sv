module top;
  int arr1[8];
  int arr2[5];
  
  initial begin
    foreach(arr1[i]) arr1[i]=$urandom%39;
    
    arr1=arr2;
    foreach(arr1[i]) $write("%0d : %0d\n",i,arr1[i]);
    foreach(arr2[i]) $write("%0d : %0d\n",i,arr2[i]);
    
    //error Array assignment or comparison to type 'int $[0:7]' from type 'int $[0:4]':  Array widths (8, 5) don't match :  Array assignment or comparison to type 'int $[0:7]' from type 'int $[0:4]':  Array widths (8, 5) don't match
    
  end
endmodule