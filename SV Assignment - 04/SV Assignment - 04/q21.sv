module top;
  int ass_arr[string];
  int DA[];
  
  initial begin
    DA = new[5];
    foreach(DA[i]) DA[i]=$urandom%50;
    ass_arr["a"]=11;
    ass_arr["b"]=31;
    ass_arr["c"]=82;
    ass_arr["d"]=21;
    $display("%p \n %p",ass_arr,DA);
    //DA.delete(2); '{}  == delete whole array
    ass_arr.delete("c"); //{"a":11, "b":31, "d":21 } 
    $display("%p \n %p",ass_arr,DA);
    
  end
endmodule