module q17;
  int inta[2:0][3:0];
  logic [4:0][5:0]array[7:0];
  
  initial begin
    foreach(inta[i,j]) inta[i][j]=$urandom_range(200,300);
    
    $display("%p",inta);
    
    foreach(array[i]) array[i] = $urandom_range(200,300);
    
    foreach(array[i]) $write("%0d ",array[i]);
  end
endmodule