module half_adder_tb;
reg a,b;
wire sum,cout;
half_adder dut(a,b,cout,sum);
initial begin
    $dumpfile("half_adder.vcd");
    $dumpvars(0, half_adder_tb);
    $monitor($time,"a=%b + b=%b cout=%b sum=%b", a, b, cout,sum);
    a=0;b=0;
    #5 a=0;b=1;
    #5 a=1;b=0;
    #5 a=1;b=1;
    #5 $finish;
end
endmodule