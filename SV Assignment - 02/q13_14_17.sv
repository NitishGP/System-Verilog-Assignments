module top;
  
  bit [4:0]c; 
  logic [4:0] l; 
  time t;
  realtime rt;
  
  initial begin
    c=5'b010xz;
    $display("%0d %b",c,c);
    l=5'b01x0z;
    $display("%0d %b",l,l);
    $display("%0d %b",c==l,l===c);
   #31.4;
    t=$time;
    rt=$realtime;
    $display("%0t %0t %0f",t,rt,rt);
  end
  
// # 8 01000
// # X 01x0z
// # 31000 31400 31.400000
endmodule

