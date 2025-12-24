module top;
  logic[15:0] memory1k[63:0];
  logic[15:0] memory1M[63:0][1023:0];
  
  task mem_initialize();
    foreach(memory1k[loc]) memory1k[loc]=0;
  endtask
   task memory_initialize();
     foreach(memory1M[i,j]) memory1M[i][j]=0;
  endtask
  
  initial begin
    $display("%p",memory1k);//initially
    
    mem_initialize();
    $display("%p",memory1k);
    
    memory_initialize();
    $display("%p",memory1M);
  end
endmodule