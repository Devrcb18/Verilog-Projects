module sixteenbitadder_tb;
 reg[15:0]a,b;
 wire[15:0]sum;
 reg cin;
 wire cout;
sixteenbitadder dut(cin,a,b,sum,cout);
 initial begin 
   $dumpfile("16bitadder.vcd");
   $dumpvars(0,sixteenbitadder_tb);
   $monitor("time= %0t , Cin= %b |a= %b  | b= %b | ==> Sum= %b |carry= %b",
   $time,cin,a,b,sum,cout);
    cin=0; a=16'd67;b=16'd45;
    #5 cin=1; a=16'd67;b=16'd45;
    #5 cin=0; a=16'd67;b=16'd45;
    #5 cin=0; a=16'hFFFF;b=16'h0002;
    #5 cin=1; a=16'hFFFF;b=16'h0002;
    #5 $finish;
  end
endmodule  