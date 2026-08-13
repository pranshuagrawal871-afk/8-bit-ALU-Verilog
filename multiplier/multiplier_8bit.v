module multiplier_8bit(input [7:0] A,B,
output [15:0]C,
output p7);
wire [7:0] pp0,pp1,pp2,pp3,pp4,pp5,pp6,pp7;
wire [15:0] row0,row1,row2,row3,row4,row5,row6,row7;
wire p1,p2,p3,p4,p5,p6;
wire [15:0] q0,q1,q2,q3,q4,q5;
assign pp0=A&{8{B[0]}};
assign pp1=A&{8{B[1]}};
assign pp2=A&{8{B[2]}};
assign pp3=A&{8{B[3]}};
assign pp4=A&{8{B[4]}};
assign pp5=A&{8{B[5]}};
assign pp6=A&{8{B[6]}};
assign pp7=A&{8{B[7]}};

assign row0={8'b0,pp0};
assign row1={7'b0,pp1,1'b0};
assign row2={6'b0,pp2,2'b0};
assign row3={5'b0,pp3,3'b0};
assign row4={4'b0,pp4,4'b0};
assign row5={3'b0,pp5,5'b0};
assign row6={2'b0,pp6,6'b0};
assign row7={1'b0,pp7,7'b0};


ripplecarry_adder_16bit r1(.A(row0), .B(row1), .cin(1'b0), .s(q0), .cout(p1));
ripplecarry_adder_16bit r2(.A(q0), .B(row2), .cin(p1), .s(q1), .cout(p2));
ripplecarry_adder_16bit r3(.A(q1), .B(row3), .cin(p2), .s(q2), .cout(p3));
ripplecarry_adder_16bit r4(.A(q2), .B(row4), .cin(p3), .s(q3), .cout(p4));
ripplecarry_adder_16bit r5(.A(q3), .B(row5), .cin(p4), .s(q4), .cout(p5));
ripplecarry_adder_16bit r6(.A(q4), .B(row6), .cin(p5), .s(q5), .cout(p6));
ripplecarry_adder_16bit r7(.A(q5), .B(row7), .cin(p6), .s(C), .cout(p7));

endmodule








