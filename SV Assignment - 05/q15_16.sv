// Write an example to explain the difference between ~ and ! operators
// ! : logical
// ~ : bitwise

//  Write an example to overload + operator with different functions
// Use different data types to map + operator to different functions
// Appropriate function should be picked based on what data types are used in + operation.

module top;
  int a=32;
 
  initial begin
    $displayb(!a,"!  ~",~a);
 
    $display("%0b %0b", &a, a&4'b1011 );
  end
endmodule