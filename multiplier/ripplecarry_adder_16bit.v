module ripplecarry_adder_16bit(input [15:0] A,B,
input cin,
output [15:0] s,
output cout);
wire c1,c2,c3;

ripplecarryadder_4bit r1(.a(A[3:0]), .b(B[3:0]), .cin(cin), .sum(s[3:0]), .carry(c1));
ripplecarryadder_4bit r2(.a(A[7:4]), .b(B[7:4]), .cin(c1), .sum(s[7:4]), .carry(c2));
ripplecarryadder_4bit r3(.a(A[11:8]), .b(B[11:8]), .cin(c2), .sum(s[11:8]), .carry(c3));
ripplecarryadder_4bit r4(.a(A[15:12]), .b(B[15:12]), .cin(c3), .sum(s[15:12]), .carry(cout));

endmodule