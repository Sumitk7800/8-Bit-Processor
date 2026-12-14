module Writeback_Unit (
input wire [31:0] instruction ,
input wire [7:0] execution_result ,
output reg [7:0] data_out ,
output reg [4:0] reg_addr_out ,
output reg [7:0] dmem_addr_out ,
output reg reg_wr_en ,
output reg dmem_wr_en
);
wire [5:0] opcode = instruction [31:26];

always @ (*) begin
// Default assignments
data_out = execution_result ;
reg_wr_en = 1'b0 ;
dmem_wr_en = 1'b0 ;
reg_addr_out = 5'd0 ;
dmem_addr_out = 8'd0 ;

if ( opcode == 6'b000000 ) begin    // MOV Immediate ( Format A )
reg_wr_en = 1'b1 ;
reg_addr_out = instruction [25:21]; // Destination Register
data_out = instruction [7:0];               // Pass the Immediate Value
end
else if ( opcode == 6'b000011 ) begin // STORE ( Format D )
dmem_wr_en = 1'b1 ;
dmem_addr_out = instruction [25:18]; // Destination Address
data_out = execution_result ;          // Value passed through ALU
end
else if ( opcode >= 6'b000100 ) begin // ALU Operations ( Format E)
reg_wr_en = 1'b1 ;
reg_addr_out = instruction [20:16]; // Rdst1 is at [20:16]
data_out = execution_result ;
end
end
endmodule
