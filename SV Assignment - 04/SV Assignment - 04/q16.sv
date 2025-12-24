module multidA;
  reg[7:0][9:0]multi_arr[8][6:0];
  
  initial begin
    foreach(multi_arr[i,j,k]) multi_arr[i][j][k]=i+j+k;
    $display("%p",multi_arr);
    
    for(int i=0;i<$size(multi_arr);i++)begin
      for(int j=0;j<$size(multi_arr);j++)begin
        for(int k=0;k<$size(multi_arr);k++)begin
          multi_arr[i][j][k]=i+j+k;
        end
      end
    end
    for(int i=0;i<$size(multi_arr);i++)begin
      for(int j=0;j<$size(multi_arr[i]);j++)begin
        for(int k=0;k<$size(multi_arr[i][j]);k++)begin
          $write("%0d ",multi_arr[i][j][k]);
        end
        $display("");
        $display("");
      end
    end
    
    $display("%0d %0d %0d %0d",$bits(multi_arr[6]),$bits(multi_arr[6][2]),$bits(multi_arr[6][2][1]),$bits(multi_arr[6][2][1][4]),);
  end
 
endmodule