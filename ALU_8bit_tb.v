module ALU_8bit_tb;
    reg [7:0] A;
    reg  [7:0] B;
    reg  [3:0] opcode;
    wire [7:0] y;
    wire Nflag;
    wire Zflag;
    wire Cflag;

    ALU_8bit A1(A,B,opcode,y,Nflag,zflag,Cflag);
initial
begin
    A=8'b11010101;
    B=8'b01101111;#5;

    opcode=4'b0000;#5;
    opcode=4'b0001;#5;
    opcode=4'b0010;#5;
    opcode=4'b0011;#5;
    opcode=4'b0100;#5;
    opcode=4'b0101;#5;
    opcode=4'b0110;#5;
    opcode=4'b0111;#5;
    opcode=4'b1000;#5;
    opcode=4'b1001;#5;
    opcode=4'b1010;#5;
    opcode=4'b1011;#5;

    $finish;


end

endmodule