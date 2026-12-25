module cla_adder(a,b,cin,sum,cout);
  input [3:0]a,b;
  input cin;
  output reg [3:0]sum;
  output reg cout;
  wire [3:0]g,p;
  reg [4:0]c;
  integer idx;
  assign p = a^b;
  assign g = a&b;
  always @(*) begin 
    c[0]=cin;
    for( idx =0;idx<4;idx=idx+1) begin
     c[idx+1]= g[idx] | (p[idx]& c[idx]);
    end
    sum = p^ c[3:0];
    cout = c[4];
  end   
endmodule
