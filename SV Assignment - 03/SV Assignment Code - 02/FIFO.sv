module FIFO;
  integer Q[$:9];
  
  function void put(input integer val);
    Q.push_back(val);
  endfunction
  function integer get(output integer vari);
    vari = Q.pop_front();
  endfunction
  
  task print();
    $display("%p",Q);
  endtask
endmodule

module top;
  integer vari;
  FIFO dut();
  
  initial begin
    for(int i=0;i<10;i++) dut.put($random%20);
    dut.print();
    
    for(int i=0;i<10;i++)begin
      dut.get(vari);
      $display("%0d",vari);
    end
  end
endmodule