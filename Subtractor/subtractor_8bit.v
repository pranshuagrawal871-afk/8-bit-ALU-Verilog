module subtractor_8bit(input [7:0] A,B,
output [7:0] s,
output bout);

wire c1,c2,c3,c4,c5,c6,c7,c8;

fulladder f1(.a(A[0]), .b(~B[0]), .cin(1'b1), .sum(s[0]), .carry(c1));
fulladder f2(.a(A[1]), .b(~B[1]), .cin(c1), .sum(s[1]), .carry(c2));
fulladder f3(.a(A[2]), .b(~B[2]), .cin(c2), .sum(s[2]), .carry(c3));
fulladder f4(.a(A[3]), .b(~B[3]), .cin(c3), .sum(s[3]), .carry(c4));
fulladder f5(.a(A[4]), .b(~B[4]), .cin(c4), .sum(s[4]), .carry(c5));
fulladder f6(.a(A[5]), .b(~B[5]), .cin(c5), .sum(s[5]), .carry(c6));
fulladder f7(.a(A[6]), .b(~B[6]), .cin(c6), .sum(s[6]), .carry(c7));
fulladder f8(.a(A[7]), .b(~B[7]), .cin(c7), .sum(s[7]), .carry(c8));
assign bout=~c8;

endmodule
