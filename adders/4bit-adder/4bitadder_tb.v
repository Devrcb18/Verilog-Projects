module four_bitadder_tb;
reg [3:0]a,b;
reg cin;
wire[3:0]sum;
wire cout;
fourbitadder uut(cin,a,b,sum,cout);
initial begin
   $dumpfile("4bitadder.vcd");
   $dumpvars(0,four_bitadder_tb);
   $monitor("time- %0t  C= %b | A= %b | B= %b  --> Sum= %b Carry =%b"
    ,$time,cin,a,b,sum,cout);
    cin=0;a=4'd5; b=4'd5;
    #5 cin=1;a=4'd5; b=4'd5;
    #5 cin=1;a=4'd8;b=4'd7;
    #5 cin=0;a=4'd8;b=4'd7;
    #5 $finish;
end 
endmodule    
