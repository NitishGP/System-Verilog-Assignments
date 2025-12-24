// Implement code for following
// Int var;
// Int intA[100], intA1[200];
// Write a logic to set a flag(exist_f) to ‘1’ if ‘var’ matches with any of the both array elements
// Hint: probably can be implemented using for loop
// Try implementing same using set membership operator (inside )

module top;
  int vari;
  int intA[100], intA1[200];
  bit exist_f;
  
  initial begin
    vari=22;
    exist_f=0;
    foreach(intA[i]) intA[i]=$urandom_range(100,200);
    foreach(intA1[i]) intA1[i]=$urandom_range(150,400);
    for(int i=0;i<$size(intA1);i++) begin
      if(vari==intA[i] || vari==intA1[i]) exist_f=1;
    end
    
    if(exist_f) $display("%0d is present", vari);
    else $display("Not present");
    
    assert(vari inside {intA,intA1});
  end
endmodule