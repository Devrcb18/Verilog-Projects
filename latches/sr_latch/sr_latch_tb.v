module  sr_latch_tb;
 reg in_e,in_s,in_r,in_q;
 wire o_q,o_q_neg;
sr_latch dut(
    .in_e(in_e),.in_s(in_s),.in_r(in_r),.in_q(in_q),
    .o_q(o_q),.o_q_neg(o_q_neg));
initial begin 
  $dumpfile("sr_latch.vcd");
  $dumpvars(0,sr_latch_tb);
  $monitor("time- %1t s   E= %b | Q= %b | s= %b | r= %b => Q = %b | Q`= %b "
  ,$time,in_e,in_q,in_s,in_r,o_q,o_q_neg);
    in_e=0; in_s=0; in_r=0; in_q=0;
    #5 in_e=0; in_s=0; in_r=0; in_q=1;
    #5 in_e=0; in_s=0; in_r=1; in_q=0;
    #5 in_e=0; in_s=0; in_r=1; in_q=1;
    #5 in_e=0; in_s=1; in_r=0; in_q=0;
    #5 in_e=0; in_s=1; in_r=0; in_q=1;
    #5 in_e=0; in_s=1; in_r=1; in_q=0;
    #5 in_e=0; in_s=1; in_r=1; in_q=1;
    #5 in_e=1; in_s=0; in_r=0; in_q=0;
    #5 in_e=1; in_s=0; in_r=0; in_q=1;
    #5 in_e=1; in_s=0; in_r=1; in_q=0;
    #5 in_e=1; in_s=0; in_r=1; in_q=1;
    #5 in_e=1; in_s=1; in_r=0; in_q=0;
    #5 in_e=1; in_s=1; in_r=0; in_q=1;
    #5 in_e=1; in_s=1; in_r=1; in_q=0;
    #5 in_e=1; in_s=1; in_r=1; in_q=1;
    #5 $finish;
end
endmodule  