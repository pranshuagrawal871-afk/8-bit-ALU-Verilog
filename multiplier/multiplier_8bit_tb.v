module multiplier_8bit_tb;
reg [7:0] A,B;
wire [15:0] C;

multiplier_8bit m1(A,B,C);

initial 
begin
    A=8'b11011010;B=8'b10010011;#5;
    A=8'b11110000;B=8'b00001111;#5;
    A=8'd5;B=8'd12;#5;
    A=8'b1;B=8'b1;#5;
    A=8'b1;B=8'b0;#5;
    $finish;
end
endmodule