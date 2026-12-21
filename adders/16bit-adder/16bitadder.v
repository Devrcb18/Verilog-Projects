module fourbitadder(cin,a,b,sum,cout);
 input [3:0]a,b;
 input cin;
 output [3:0]sum;
 output cout;
 assign {cout,sum}={1'b0,a}+{1'b0,b}+cin;
endmodule

module sixteenbitadder(cin,a,b,sum,cout);
    input [15:0]a,b;
    input cin;
    output [15:0]sum;
    output cout;
    wire [2:0]t;
    fourbitadder a0(cin,a[3:0],b[3:0],sum[3:0],t[0]);
    fourbitadder a1(t[0],a[7:4],b[7:4],sum[7:4],t[1]);
    fourbitadder a2(t[1],a[11:8],b[11:8],sum[11:8],t[2]);
    fourbitadder a3(t[2],a[15:12],b[15:12],sum[15:12],cout);
endmodule    
    
    