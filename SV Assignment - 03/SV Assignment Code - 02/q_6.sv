module top;
  
  int intQ[$];
  int intQ1[$:4];
  logic flag;
  
  initial begin
    
    for(int i=0;i<5;i++) intQ.push_back($urandom_range(50,100));
    
    //display in all formats
    $display(intQ);
    
    foreach(intQ[i]) $display("%0d:%0d", i, intQ[i]); 
    $display("");
    for(int i=0;i<intQ.size();i++) $display("%0d:%0d", i, intQ[i]); 
    
  
    for(int i=0;i<intQ.size();i++) intQ1.push_back($urandom_range(10,20)); 
    $display("%p",intQ1);
    //compare both arrays
   
    flag=0;
    for(int j=0;j<intQ.size();j++) begin
      if(intQ[j]!=intQ1[j]) flag=1; 
    end
    
    if(flag)begin  $display("Arrays are not equal"); end
    else begin  $display("Arrays are equal"); end
   
    flag=0;
    foreach(intQ[i]) begin
      if(intQ[i]!=intQ1[i]) flag=1; 
    end
    
    if(flag)begin $display("Arrays are not equal"); end
      else begin $display("Arrays are equal"); end
    
    assert(intQ!=intQ1);
    $display("");
    
    //duplicate/copy by for
    for(int i=0;i<5;i++) intQ1.push_back(intQ[i]);
    $display("%p",intQ1);
    
    flag=0;
    for(int i=0;i<$size(intQ);i++) begin
      if(intQ[i]!=intQ1[i]) flag=1; 
    end
    if(flag) $display("Arrays are not equal");
    else $display("Arrays are equal");
    
  end
endmodule