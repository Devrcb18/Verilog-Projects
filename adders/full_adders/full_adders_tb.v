module full_adders_tb;
reg a,b,cin;
wire sum,cout;
full_adder dut(cin,a,b,sum,cout);
initial begin
    $dumpfile("full_adders.vcd");
    $dumpvars(0,full_adders_tb);
    $monitor($time,"C= %b | A= %b | B= %b  --> Sum= %b Carry =%b"
    ,cin,a,b,sum,cout);
    cin=0;a=0; b=0;
    #5 cin=1;a=0;b=0;cin=1;
    #5 cin=0;a=0;b=1;
    #5 cin=1;a=0;b=1;
    #5 cin=0;a=1;b=0;
    #5 cin=1;a=1;b=0;
    #5 cin=0;a=1;b=1;
    #5 cin=1;a=1;b=1;
    #5 $finish;
end
endmodule
