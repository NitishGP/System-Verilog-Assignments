module top;
  
  //Question - 01
  int intA[5];
  int intA1[5];
  int intDA[];
  int intDA1[];
  int intQ[$];
  logic[3:0] logicVec;
  logic logicArr[3:0];
  bit[1:0] bitArr[4:0];
  bit[3:0] bitvar;
  integer intArr[4:0];
  int i;
  logic flag;
  //logic flag;
  
  function void compare_arr(input int intA[],intA1[]);
 	logic flag;
    int j;
    begin
        flag=0;
      for(j=0;j<$size(intA);j++) begin
        if(intA[j]!=intA1[j]) flag=1; 
    end
    
    if(flag)begin  $display("Arrays are not equal"); end
    else begin  $display("Arrays are equal"); end
   
    end
  endfunction
  
  //Question - 04
  initial begin
    
    foreach(intA[i]) intA[i]=$urandom_range(50,100); 
    
    //display in all formats
    $display(intA);
    
    foreach(intA[i]) $display("%0d:%0d", i, intA[i]); 
    
    $display("");
    for( i=0;i<$size(intA);i++) $display("%0d:%0d", i, intA[i]);
    $display("");
    
    foreach(intA1[i]) intA1[i]=$urandom_range(10,20); 
    $display("%p",intA1);
    //compare both arrays
   compare_arr(intA,intA1);
   
    flag=0;
    foreach(intA[i]) begin
      if(intA[i]!=intA1[i]) flag=1; 
    end
    
    if(flag)begin $display("Arrays are not equal"); end
      else begin $display("Arrays are equal"); end
    
    assert(intA!=intA1);
    $display("");
    
    //duplicate/copy by for
    for(i=0;i<5;i++) intA1[i]=intA[i];
    $display("%p",intA1);
    
    flag=0;
    for(i=0;i<$size(intA);i++) begin
      if(intA[i]!=intA1[i]) flag=1; 
    end
    if(flag) $display("Arrays are not equal");
    else $display("Arrays are equal");
    
    //bit unpacked array
    
    foreach(bitArr[i]) bitArr[i]=$random;
    $display("%p",bitArr);
    
    
    
    //Question - 05
    
    
    intDA = new[5];
    foreach(intDA[i]) intDA[i]=$urandom_range(50,100); 
    
    //display in all formats
    $display(intDA);
    
    foreach(intDA[i]) $display("%0d:%0d", i, intDA[i]); 
    
    for(int i=0;i<intDA.size();i++) $display("%0d:%0d", i, intDA[i]); 
    
    
    intDA1=new[5];
    foreach(intDA1[i]) intDA1[i]=$urandom_range(10,20); 
    $display("%p",intDA1);
    //compare both arrays
    compare_arr(intDA,intDA1);
   
    flag=0;
    foreach(intDA[i]) begin
      if(intDA[i]!=intDA1[i]) flag=1; 
    end
    
    if(flag)begin $display("Arrays are not equal"); end
      else begin $display("Arrays are equal"); end
    
    assert(intDA!=intDA1);
    $display("");
    
    //duplicate/copy by for
    for(i=0;i<5;i++) intDA1[i]=intDA[i];
    $display("%p",intDA1);
    
    flag=0;
    for(i=0;i<$size(intDA);i++) begin
      if(intDA[i]!=intDA1[i]) flag=1; 
    end
    if(flag) $display("Arrays are not equal");
    else $display("Arrays are equal");
    
  end
endmodule