module LIFO;
  parameter WIDTH = 8;
  parameter DEPTH = 10;
  bit[WIDTH:0] Queue[$:DEPTH];
  
  bit[WIDTH:0] op;
  function void put(input bit[WIDTH:0] data_in);
    Queue.push_front(data_in);
  endfunction
  
  function bit[WIDTH:0] get();
    return Queue.pop_back();
  endfunction
  
  initial begin
    put(10);
    put(15);
    put(20);
    put(19);
    $display(Queue);
    $display(Queue[1:2]);//array indexing possible but only [small:big]
    

    op=get();
    $display(Queue);
    op=get();
    $display(Queue);
    op=get();
    
    $display(Queue);

  end
  
endmodule