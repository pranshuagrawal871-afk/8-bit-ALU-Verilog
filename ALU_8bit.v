module ALU_8bit(
    input  [7:0] A,
    input  [7:0] B,
    input  [3:0] opcode,
    output reg [7:0] y,
    output reg Nflag,
    output reg Zflag,
    output reg Cflag
);

wire [7:0] shift_result;
wire [7:0] add_result;
wire [7:0] sub_result;
wire [15:0] mult_result;

wire add_carry;
wire sub_borrow;


/* =========================
   SHIFTER
   ========================= */

barrelshifter_8bit b1(
    .q(A),
    .s(opcode[1:0]),
    .a(shift_result)
);


/* =========================
   ADDER
   ========================= */

ripplecarrydder_8bit r1(
    .A(A),
    .B(B),
    .cin(1'b0),
    .s(add_result),
    .cout(add_carry)
);


/* =========================
   SUBTRACTOR
   ========================= */

subtractor_8bit s1(
    .A(A),
    .B(B),
    .s(sub_result),
    .bout(sub_borrow)
);


/* =========================
   MULTIPLIER
   ========================= */

multiplier_8bit m1(
    .A(A),
    .B(B),
    .C(mult_result)
);


/* =========================
   ALU CONTROL
   ========================= */

always @(*) begin

    /* Default values */

    y     = 8'b00000000;
    Cflag = 1'b0;

    case(opcode)

        /* -----------------
           0000 : LSL
           ----------------- */

        4'b0000:
        begin
            y = shift_result;
            Cflag = A[7];
        end


        /* -----------------
           0001 : LSR
           ----------------- */

        4'b0001:
        begin
            y = shift_result;
            Cflag = A[0];
        end


        /* -----------------
           0010 : ASR
           ----------------- */

        4'b0010:
        begin
            y = shift_result;
            Cflag = A[0];
        end


        /* -----------------
           0011 : ROR
           ----------------- */

        4'b0011:
        begin
            y = shift_result;
            Cflag = 1'b0;
        end


        /* -----------------
           0100 : ADD
           ----------------- */

        4'b0100:
        begin
            y = add_result;
            Cflag = add_carry;
        end


        /* -----------------
           0101 : SUB
           ----------------- */

        4'b0101:
        begin
            y = sub_result;
            Cflag = ~sub_borrow;
        end


        /* -----------------
           0110 : MUL
           ----------------- */

        4'b0110:
        begin
            y = mult_result[7:0];
            Cflag = mult_result[15];
        end


        /* -----------------
           0111 : AND
           ----------------- */

        4'b0111:
        begin
            y = A & B;
            Cflag = 1'b0;
        end


        /* -----------------
           1000 : OR
           ----------------- */

        4'b1000:
        begin
            y = A | B;
            Cflag = 1'b0;
        end


        /* -----------------
           1001 : NAND
           ----------------- */

        4'b1001:
        begin
            y = ~(A & B);
            Cflag = 1'b0;
        end


        /* -----------------
           1010 : NOR
           ----------------- */

        4'b1010:
        begin
            y = ~(A | B);
            Cflag = 1'b0;
        end


        /* -----------------
           1011 : XOR
           ----------------- */

        4'b1011:
        begin
            y = A ^ B;
            Cflag = 1'b0;
        end


        /* -----------------
           DEFAULT
           ----------------- */

        default:
        begin
            y = 8'b00000000;
            Cflag = 1'b0;
        end

    endcase


    /* =====================
       FLAGS
       ===================== */

    Nflag = y[7];
    Zflag = ~|y;

end

endmodule