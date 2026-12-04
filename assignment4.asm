module main; /*testbench*/
reg [31:0] a;
reg [31:0] b;
reg cin;
reg [3:0] op;
wire [31:0] result;
wire cout, zero;
integer i;
thirtytwo_bit_alu ta0 ( .A (a), .B (b), .Cin (cin), .Op (op), .Result (result), .Cout (cout), .Zero (zero) );
initial begin
a <= 0;
b <= 0;
cin <= 0;
op <= 0;
$monitor ("a=0x%0h b=0x%0h cin=0x%0h op=0x%0h result=0x%0h cout=0x%0h zero=0x%0h", a, b, cin, op, result, cout, zero);
for (i = 0; i < 100; i = i+1) begin /*changed i from 1000 to 100 to accommodate online simulator*/
#10 a <= $random;
b <= $random;
cin <= $random;
op <= $random;
end
end
endmodule



/*The topmost module. It takes 32-bit inputs A and B, and performs the arithmetic logics OR, AND, NOR, ADD, SUB and SLT on them. The outputs are the 32-bit Result, and the 1-bit Cout and Zero. */
module thirtytwo_bit_alu (A, B, Cin, Op, Result, Cout, Zero);
input [31:0] A; /*32-bit operand*/
input [31:0] B; /*32-bit operand*/
input Cin; /*This ends up being useless; has no effect on any outputs.*/
input [3:0] Op; /*4-bit input Op where Op[0] is Ainvert, Op[1] is Binvert, and Op[3:2] becomes the input Op of every instance of the full_adder_en module.*/
output [31:0] Result; 
output Cout, Zero;
wire C0, C1, C2, C3, C4, C5, C6, C7,C8, C9, C10, C11, C12, C13, C14, C15,
C16, C17, C18, C19, C20, C21, C22, C23,C24, C25, C26, C27, C28, C29, C30; /*total 31 wires*/

/* We create 32 instances of the full_adder_en module, labelled from FA1 to FA32.
Every enhanced adder operates on one unique bit of A and B, which is why we have 32 such enhanced adders for our 32-bit inputs A and B.
Every enhanced adder outputs one bit of the 32-bit Result.
For every enhanced adder, its internal ports Ainvert, Binvert and Op[1:0] take the values of Op[0], Op[1] and Op[3:2] respectively from the input Op of the 32_bit_alu.
From FA2 to FA32, the input Less of the enhanced adder has binary value 0. However, for FA1, the input Less is equivalent to the wire LT that is assigned in the later lines.
The carryouts of the enhanced adders start from wire C0 which is the carryout of FA1 and goes all the way to wire C30 which is the carryout of FA31. The carryout of FA32 is the Cout of the 32_bit_alu module.
The carryin of each enhanced adder is the carryout of the previous adder. So, the carryins of the enhanced adders start from wire C0 which is the carryin of FA2 and goes all the way to wire C30 which is the carryin of FA32. The carryin of FA1, however, is the same as its Binvert, i.e., Op[1] of the Op of the 32_bit_alu module. */
full_adder_en FA1(A[0], B[0], Op[1], Op[0], Op[1], Op[3:2], LT, Result[0], C0);
full_adder_en FA2(A[1], B[1], C0, Op[0], Op[1], Op[3:2], 1'b0, Result[1], C1);
full_adder_en FA3(A[2], B[2], C1, Op[0], Op[1], Op[3:2], 1'b0, Result[2], C2);
full_adder_en FA4(A[3], B[3], C2, Op[0], Op[1], Op[3:2], 1'b0, Result[3], C3);
full_adder_en FA5(A[4], B[4], C3, Op[0], Op[1], Op[3:2], 1'b0, Result[4], C4);
full_adder_en FA6(A[5], B[5], C4, Op[0], Op[1], Op[3:2], 1'b0, Result[5], C5);
full_adder_en FA7(A[6], B[6], C5, Op[0], Op[1], Op[3:2], 1'b0, Result[6], C6);
full_adder_en FA8(A[7], B[7], C6, Op[0], Op[1], Op[3:2], 1'b0, Result[7], C7);
full_adder_en FA9(A[8], B[8], C7, Op[0], Op[1], Op[3:2], 1'b0, Result[8], C8);
full_adder_en FA10(A[9], B[9], C8, Op[0], Op[1], Op[3:2], 1'b0, Result[9], C9);
full_adder_en FA11(A[10], B[10], C9, Op[0], Op[1], Op[3:2], 1'b0, Result[10], C10);
full_adder_en FA12(A[11], B[11], C10, Op[0], Op[1], Op[3:2], 1'b0, Result[11], C11);
full_adder_en FA13(A[12], B[12], C11, Op[0], Op[1], Op[3:2], 1'b0, Result[12], C12);
full_adder_en FA14(A[13], B[13], C12, Op[0], Op[1], Op[3:2], 1'b0, Result[13], C13); 
full_adder_en FA15(A[14], B[14], C13, Op[0], Op[1], Op[3:2], 1'b0, Result[14], C14); 
full_adder_en FA16(A[15], B[15], C14, Op[0], Op[1], Op[3:2], 1'b0, Result[15], C15);
full_adder_en FA17(A[16], B[16], C15, Op[0], Op[1], Op[3:2], 1'b0, Result[16], C16);
full_adder_en FA18(A[17], B[17], C16, Op[0], Op[1], Op[3:2], 1'b0, Result[17], C17);
full_adder_en FA19(A[18], B[18], C17, Op[0], Op[1], Op[3:2], 1'b0, Result[18], C18);
full_adder_en FA20(A[19], B[19], C18, Op[0], Op[1], Op[3:2], 1'b0, Result[19], C19);
full_adder_en FA21(A[20], B[20], C19, Op[0], Op[1], Op[3:2], 1'b0, Result[20], C20);
full_adder_en FA22(A[21], B[21], C20, Op[0], Op[1], Op[3:2], 1'b0, Result[21], C21);
full_adder_en FA23(A[22], B[22], C21, Op[0], Op[1], Op[3:2], 1'b0, Result[22], C22);
full_adder_en FA24(A[23], B[23], C22, Op[0], Op[1], Op[3:2], 1'b0, Result[23], C23);
full_adder_en FA25(A[24], B[24], C23, Op[0], Op[1], Op[3:2], 1'b0, Result[24], C24);
full_adder_en FA26(A[25], B[25], C24, Op[0], Op[1], Op[3:2], 1'b0, Result[25], C25);
full_adder_en FA27(A[26], B[26], C25, Op[0], Op[1], Op[3:2], 1'b0, Result[26], C26);
full_adder_en FA28(A[27], B[27], C26, Op[0], Op[1], Op[3:2], 1'b0, Result[27], C27);
full_adder_en FA29(A[28], B[28], C27, Op[0], Op[1], Op[3:2], 1'b0, Result[28], C28);
full_adder_en FA30(A[29], B[29], C28, Op[0], Op[1], Op[3:2], 1'b0, Result[29], C29); 
full_adder_en FA31(A[30], B[30], C29, Op[0], Op[1], Op[3:2], 1'b0, Result[30], C30); 
full_adder_en FA32(A[31], B[31], C30, Op[0], Op[1], Op[3:2], 1'b0, Result[31], Cout);

assign Overflow = C30 ^ Cout; /*C30 XORed with Cout*/
assign LT = Overflow ^ Result[31]; /*Overflow XORed with the most significant bit of Result*/

/*Zero is the NOR of all 32 Result bits from the 32 enhanced adders*/
assign Zero = ~ (Result[0] | Result[1] | Result[2] | Result[3] | Result[4] | Result[5] | Result[6] | Result[7] | Result[8] | Result[9] | Result[10] | Result[11] | Result[12] | Result[13] | Result[14] | Result[15] | Result[16] | Result[17] | Result[18] | Result[19] | Result[20] | Result[21] | Result[22] | Result[23] |  Result[24] | Result[25] | Result[26] | Result[27] | Result[28] | Result[29] | Result[30] | Result[31]);
endmodule



/*1-bit enhanced full-adder which can perform OR, AND, NOR, ADD, SUB and SLT logic. It includes instances of the mux2x1, the mux4x1 and the full_adder modules.*/
module full_adder_en (A, B, Cin, Ainvert, Binvert, Op, Less, Result, Cout);
input A, B, Cin; /*1-bit inputs A, B and Cin are the operands.*/
input Ainvert, Binvert, Less; /*1-bit inputs Ainvert and Binvert decide whether A and B are negated respectively. 1-bit input Less is used to implement the SLT logic.*/
input [1:0] Op; /*2-bit input Op acts as the selection bits for m3, which is instantiated in later lines.*/
output Result, Cout;
wire N1, N2, andX, orX, sumX;
mux2x1 m1(A, ~A, Ainvert, N1); /*m1 is an instance of the mux2x1 module. Its ouput wire N1 will either carry A or negation of A. Here, Ainvert is the select bit.*/
mux2x1 m2(B, ~B, Binvert, N2); /*m2 is another instance of the mux2x1 module. Its ouput wire N2 will either carry B or negation of B. Here, Binvert is the select bit.*/
assign andX = N1 & N2; /*wires N1 and N2 are ANDed*/
assign orX = N1 | N2; /*wires N1 and N2 are ORed*/
full_adder A1 (N1, N2, Cin, sumX, Cout); /*A1 is an instance of the full_adder module. N1, N2 and Cin are taken as inputs to be added. sumX is the output Sum of the full-adder. The carryout of A1 is the carryout Cout of the full_adder_en module itself.*/
mux4x1 m3(andX, orX, sumX, Less, Op[1:0], Result); /*m3 is an instance of the mux4x1 module. andX, orX, sumX and Less are the four input bits. Op[1:0] are the slection bits. The output Q of m3 is the output Result of the full_adder_en module.*/
endmodule


/*1-bit binary full-adder which takes A, B and Cin as inputs to give the sum Sum and the carryout Cout as outputs*/
module full_adder (A, B, Cin, Sum, Cout);
input A, B, Cin;
output Sum, Cout;
assign Sum = (A & B & Cin) | (~A & ~B & Cin) | (~A & B & ~Cin) | (A & ~B & ~Cin);
assign Cout = (A & Cin) | (A & B) | (B & Cin);
endmodule


/*2-bit input Sel selects whether output Q will take the value of the 1-bit inputs A, B, C or D*/
module mux4x1 (A, B, C, D, Sel, Q);
input A, B, C, D;
input [1:0] Sel;
output Q;
reg Q;
always @(*) 
if (Sel==2'b00)
Q = A;
else if (Sel == 2'b01)
Q = B;
else if (Sel == 2'b10)
Q = C;
else
Q = D;
endmodule


/*1-bit input Sel selects whether output Q will take the value of inputs A or B*/
module mux2x1 (A, B, Sel, Q);
input A, B, Sel;
output Q;
reg Q;
always @(*)
if (Sel==1'b0)
Q = A;
else if (Sel == 1'b1)
Q = B;
endmodule
