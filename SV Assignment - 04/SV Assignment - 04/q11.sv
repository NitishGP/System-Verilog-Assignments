module top;
  int intarr[5];
  string strarr[5];
  
  initial begin
    foreach(intarr[i]) intarr[i]=$urandom;
    $display("%p %p",intarr,strarr);
    
  //  strarr=intarr;
    //Illegal assignment to type 'string $[0:4]' from type 'int $[0:4]': Arrays have different dimensions or elements.
	
//     strarr= string '(strarr);
//     $display("%p %p",intarr,strarr);
    
  end
endmodule