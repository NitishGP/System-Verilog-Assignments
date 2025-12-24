// Code your testbench here
// or browse Examples
//`include "q10_16.sv"

module top;
  int arr[9] = {11,22,33,44,55,66,77,88,99};
  int i,temp;
  initial begin
    $display("%p",arr);
    for(i=0;i<$size(arr)/2;i++)begin
      temp=arr[i];
      arr[i]=arr[$size(arr)-1-i];
      arr[$size(arr)-1-i]=temp;
    end
    
    $display("%p",arr);
  end
endmodule

