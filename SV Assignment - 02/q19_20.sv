module top;
  
  reg [8*4:1]str;
  string stg,stt;
  
  initial begin
    $display("default:::%b %b",str,stg);
    
    str="hello!"; //fixed size in .v
    stg="hello!"; //dynamic size in .sv
    
    $display("%0s %0s",str,stg);
    //# llo! hello!
    $display("%s len=%0d", stg, stg.len());
    stg.putc(2,"N");
    $display("%s putc=%s", stg, stt);
    $display("%s getc=%s", stg, stg.getc(4));
    $display("%s upper=%s", stg, stg.toupper());
    $display("%s lower=%s", stg, stg.tolower());
    $display("%s substr=%s", stg, stg.substr(3,5));
    
// # hello! len=6
// # heNlo! putc=
// # heNlo! getc= 111
// # heNlo! upper=HENLO!
// # heNlo! lower=henlo!
// # heNlo! substr=lo!
    
    if(str==stg) $display("same string");
    else $display("different");
    
    assert(str==stg);
    
// # ** Error: Assertion error.
  end
  
  
endmodule

