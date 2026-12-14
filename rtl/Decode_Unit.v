module Decode_Unit (
input wire [31:0] instruction ,
output reg [7:0] A ,
output reg [7:0] B ,
input wire [7:0] reg_data_A_in ,
input wire [7:0] reg_data_B_in ,
output reg [4:0] reg_read_addr_A ,
output reg [4:0] reg_read_addr_B
);
wire [5:0] opcode = instruction [31:26];

always @ (*) begin
// Default assignments to prevent latches
reg_read_addr_A = 5'd0 ;
reg_read_addr_B = 5'd0 ;
A = 8'd0 ;
B = 8'd0 ;

if ( opcode == 6'b000011 ) begin // STORE ( Format D )
reg_read_addr_A = instruction [4:0]; // Rsrc is at [4:0]
A = reg_data_A_in ;
end
else if ( opcode >= 6'b000100 ) begin // ALU Operations ( Format E)
reg_read_addr_A = instruction [9:5]; // Rsrc2 is at [9:5]
reg_read_addr_B = instruction [4:0]; // Rsrc1 is at [4:0]
A = reg_data_A_in ;
B = reg_data_B_in ;
end
end
endmodule
