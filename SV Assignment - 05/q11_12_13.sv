// Write an example of array concatenation

//  Write an example of string concatenation

//  Write an illegal example of concatenation
// Any concatenation that tool does not support
// Hint: concatenation of fixed size array with Queue
// // 
 module top;
  
  byte a,b;
  string c,d,e;
   int arr1[4]='{0,5,1,5};
   int arr2[3]='{5,8,7};
   int con_arr[7];
  initial begin
    a=8'haa;
    b=8'h28;
    
    $display("%0b %0b :: %0b",a,b,{a,b});
    
    c="sonu";
    d="panda";
    $display("%0s %0s :: %0s",c,d,{c,d});
    
    
    $display("%0d %0s :: %0d",a,c,{a,c});// wrong
    
//     arr2.push_back(999);
//     arr2.push_back(999);
    
    //con_arr= '{arr1,arr2};
    $display("%p\n %p\n %p",arr1,arr2,{arr1,arr2}); //wrong
  end
endmodule