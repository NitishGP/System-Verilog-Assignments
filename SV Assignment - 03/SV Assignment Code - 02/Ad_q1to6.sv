 module top;
   integer Q[$];
   integer DA[];
   integer intDA[];
   integer size;
   byte DA2[];
   initial begin
     $value$plusargs("size=%0d",size);
     //q1
     DA=new[size];
     foreach(DA[i]) DA[i]=$random%30;
     foreach(DA[i]) Q.push_back(DA[i]);
     $display("%p \n %p",DA,Q);
     
     //q2
     for(int i=0;i<5;i++) intDA[i]=$random%30;
     $display("%p",intDA); // '{} = returns empty array
     
     //q3
     DA2 = new[10];
     foreach(DA2[i]) DA2[i]=i;
     $display(DA2);
     
     DA2= new[20] (DA2);
     $display(DA2);
     //q4
     Q.delete();
     Q.push_back(10);
     $display(Q);//in queue memory is allocated by in run time automatically
     
     //q5(reverse array using queue)
     DA=new[10];
     
     
     foreach(DA[i]) DA[i]=$urandom%69;
     $display(DA);
     foreach(DA[i]) Q.push_back(DA[i]);
     foreach(DA[i]) DA[i]=Q.pop_back();
     $display(DA);
     $display(Q);
     
     //q6
     foreach(DA[i])Q.push_front(1);
     assert(Q==DA); //Assertion error --> not true; if true --> gives nothing
   end
 endmodule