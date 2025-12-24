module top;
  int int_arr[int];
  int vari;
    int f_index,l_index,temp,max;
  
//   task reverse(input int arr[int]);
//     int f_index,l_index,temp;
//     begin
//       arr.first(f_index);
//       arr.last(l_index);
//       for(int i=0;i<$size(arr)/2;i++)begin
//         temp=arr[f_index];
//         arr[f_index]=arr[l_index];
//         arr[l_index]=temp;
//         arr.prev(l_index);
//         arr.next(f_index);
//       end
      
//     end
//   endtask
  initial begin
    
    for(int i=0;i<10;i++)begin
      vari=$urandom_range(10,40);
      if(int_arr.exists(vari)) i--;
      else int_arr[vari] = $urandom_range(200,300);
    end
    
    foreach(int_arr[i]) $write("%0d ",int_arr[i]);
    $display("\n",int_arr);
   
    //reverse
      int_arr.first(f_index);
      int_arr.last(l_index);
    for(int i=0;i<$size(int_arr)/2;i++)begin
        temp=int_arr[f_index];
      	int_arr[f_index]=int_arr[l_index];
        int_arr[l_index]=temp;
        int_arr.prev(l_index);
        int_arr.next(f_index);
    end
    $display(int_arr);
    
    //max index
    int_arr.last(l_index);
    $display("The max index :",l_index);
    
    max=0;
    //max elem
    foreach(int_arr[i])begin
      if(int_arr[i]>max) max=int_arr[i];
    end
    
    $display("The max value in array is",max);
  end
endmodule