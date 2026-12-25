module sr_latch(in_s,in_e,in_r,in_q,o_q,o_q_neg);
    input in_s,in_e,in_r,in_q;
    output o_q,o_q_neg;
    assign o_q = (in_e == 0) ? in_q :
    (in_s==0 && in_r==0)? in_q :
    (in_s==1 && in_r==0)? 1'b1:
    (in_s==0 && in_r==1)? 1'b0:
    1'bx;
    assign o_q_neg = ~ o_q;
endmodule    