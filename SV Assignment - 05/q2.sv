// Using streaming operator, push data into queue.
// Take 128 bits of data and push it into byte queue.
// Observe the output of both left and right streaming
// Take 128 bits of data and push it into nibble queue
// Observe the output of both left and right streamin

typedef bit[3:0] nibble;
module top;
  bit[127:0] a;
  
  byte Que[$];
  nibble Que_nib[$];
  
  initial begin
    a=128'h1234567890abcdef2143658709badcfe;
    
    Que={>>byte{a}};//push_front hauchi
    $displayh("Right STreaming:::",Que);
    
    Que.delete();
    
    Que={<<byte{a}};
    $displayh("Left STreaming:::",Que);
    
    
    Que_nib={>>nibble{a}};
    $displayh("Right STreaming:::",Que_nib);
    
     Que_nib.delete();
    
    Que_nib={<<nibble{a}};
    $displayh("Left STreaming:::",Que_nib);

    
    
  end
endmodule