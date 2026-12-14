module ALU (
input wire [7:0] A ,
input wire [7:0] B ,
input wire [5:0] opcode ,
output reg [7:0] C
);
always @ (*) begin
case ( opcode )
6'b000100 : C = A + B ; // ADD
6'b001111 : C = A << B ;        // LLSH ( Logical Left Shift )
6'b000011 : C = A ;             // Pass A through for STORE
default :     C = 8'd0 ;
endcase
end
endmodule
