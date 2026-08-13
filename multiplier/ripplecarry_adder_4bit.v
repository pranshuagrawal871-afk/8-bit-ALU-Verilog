module ripplecarryadder_4bit(input [3:0] a,b,
input cin,
output [3:0] sum,
output carry);
wire c1,c2,c3;
fulladder f1(.a(a[0]), .b(b[0]), .cin(cin), .sum(sum[0]), .carry(c1));
fulladder f2(.a(a[1]), .b(b[1]), .cin(c1), .sum(sum[1]), .carry(c2));
fulladder f3(.a(a[2]), .b(b[2]), .cin(c2), .sum(sum[2]), .carry(c3));
fulladder f4(.a(a[3]), .b(b[3]), .cin(c3), .sum(sum[3]), .carry(carry));
endmodule
