module Stack;
  `define DATATYPE int
  parameter DEPTH = 10;
  `DATATYPE Queue[$:DEPTH];
  
  `DATATYPE op;
  function void put(input `DATATYPE data_in);
    Queue.push_front(data_in);
  endfunction
  
  function `DATATYPE get();
    return Queue.pop_front();
  endfunction
  
  initial begin
    put(10);
    put(15);
    put(20);
    put(19);
    $display(Queue);
    
    op=get();
    $display(Queue);
    op=get();
    $display(Queue);
    op=get();
    $display(Queue);
  end
  
endmodule