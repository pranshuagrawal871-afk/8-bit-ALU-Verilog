module barrelshifter_8bit_tb;
reg [7:0] q;
reg [1:0] s;
wire [7:0] a;

barrelshifter_8bit b1(q,s,a);

initial
begin
    q=8'b11011001;#5;

    s=2'b00;#5;
    s=2'b01;#5;
    s=2'b10;#5;
    s=2'b11;#5;

    $finish;



end
endmodule