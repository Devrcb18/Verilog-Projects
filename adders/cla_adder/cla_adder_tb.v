module cla_adder_tb;
 reg [3:0]a,b;
 reg cin;
 wire [3:0]sum;
 wire cout;
 integer i,j,k;
 integer error=0;
 cla_adder dut(a,b,cin,sum,cout);
 initial begin 
 $dumpfile("cla_adder.vcd");
 $dumpvars(0,cla_adder_tb);
 for( k=0;k<16;k=k+1) begin
  for( i=0;i<16;i=i+1) begin
   for( j=0;j<2;j=j+1) begin
      cin =k[0];
      a=i[3:0];
      b=j[3:0];
      #5;
      if({cout,sum}!==(a+b+cin)) begin
      $monitor("fail over a=%b b=%b cin =%b",a,b,cin);
      error =error+1;
      end
   end
  end
 end
 #5;
  $monitor("errors found = %b",error);
 $finish;
 end
 endmodule      