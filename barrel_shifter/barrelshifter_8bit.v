module barrelshifter_8bit(
    input [7:0] q,
    input [1:0] s,
    output [7:0] a
);

mux_4to1 m0(.i({q[1], q[1], q[1], 1'b0}), .s(s), .y(a[0]));
mux_4to1 m1(.i({q[2], q[2], q[2], q[0]}),  .s(s), .y(a[1]));
mux_4to1 m2(.i({q[3], q[3], q[3], q[1]}),  .s(s), .y(a[2]));
mux_4to1 m3(.i({q[4], q[4], q[4], q[2]}),  .s(s), .y(a[3]));
mux_4to1 m4(.i({q[5], q[5], q[5], q[3]}),  .s(s), .y(a[4]));
mux_4to1 m5(.i({q[6], q[6], q[6], q[4]}),  .s(s), .y(a[5]));
mux_4to1 m6(.i({q[7], q[7], q[7], q[5]}),  .s(s), .y(a[6]));
mux_4to1 m7(.i({q[0], q[7], 1'b0, q[6]}),  .s(s), .y(a[7]));

endmodule