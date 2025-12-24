module top;
  int str_arr[string];
  string vari;
  string f_index,l_index;
  int temp,max;
  
  initial begin
    
    for(int i=0;i<10;i++)begin
      vari=$sformatf("str_%0d",i);
      if(str_arr.exists(vari)) i--;
      else str_arr[vari] = $urandom_range(200,300);
    end
    
    foreach(str_arr[i]) $write("%0d ",str_arr[i]);
    $display("\n",str_arr);
   
    //reverse
      str_arr.first(f_index);
      str_arr.last(l_index);
    for(int i=0;i<$size(str_arr)/2;i++)begin
        temp=str_arr[f_index];
      str_arr[f_index]=str_arr[l_index];
        str_arr[l_index]=temp;
        str_arr.prev(l_index);
        str_arr.next(f_index);
    end
    $display(str_arr);
    
    //max index
    str_arr.last(l_index);
    $display("The max index :",l_index);
    
    max=0;
    //max elem
    foreach(str_arr[i])begin
      if(str_arr[i]>max) max=str_arr[i];
    end
    
    $display("The max value in array is",max);
  end
endmodule