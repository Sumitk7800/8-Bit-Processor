// ============================================================================
// 8 - BIT HARVARD PROCESSOR - SINGLE FILE ARCHITECTURE
// Contains : Fetch , Decode , RegFile , ALU , DataMem , Writeback , Top , & Testbench
// ============================================================================

// ----------------------------------------------------------------------------
// 1.INSTRUCTION FETCH UNIT
// ----------------------------------------------------------------------------
module Fetch_Unit (
input clk ,
input reset ,
input load_en ,
input [31:0] tb_instr_in ,
input [5:0] read_addr ,
output [31:0] instr_out
);
reg [31:0] instr_mem [0:63];
reg [5:0] pc ;

always @ ( posedge clk or posedge reset ) begin
if ( reset ) begin
pc <= 6'b000000 ;
end else if ( load_en ) begin
instr_mem [ pc ] <= tb_instr_in ;
pc <= pc + 1;
end
end

assign instr_out = instr_mem [ read_addr ];
endmodule

// ----------------------------------------------------------------------------
// 2.INSTRUCTION DECODE UNIT
// ----------------------------------------------------------------------------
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

// ----------------------------------------------------------------------------
// 3.REGISTER FILE
// ----------------------------------------------------------------------------
module Register_File (
input clk ,
input write_en ,
input [4:0] read_addr ,
input [4:0] write_addr ,
input [7:0] data_in ,
output [7:0] data_out
);
reg [7:0] reg_array [0:31];

always @ ( posedge clk ) begin
if ( write_en ) begin
reg_array [ write_addr ] <= data_in ;
end
end

assign data_out = reg_array [ read_addr ];
endmodule

// ----------------------------------------------------------------------------
// 4.ARITHMETIC LOGIC UNIT ( ALU )
// ----------------------------------------------------------------------------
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

// ----------------------------------------------------------------------------
// 5.DATA MEMORY
// ----------------------------------------------------------------------------
module Data_Memory (
input clk ,
input write_en ,
input [7:0] read_addr ,
input [7:0] write_addr ,
input [7:0] data_in ,
output [7:0] data_out
);
reg [7:0] mem_array [0:255];

always @ ( posedge clk ) begin
if ( write_en ) begin
mem_array [ write_addr ] <= data_in ;
end
end

assign data_out = mem_array [ read_addr ];
endmodule

// ----------------------------------------------------------------------------
// 6.WRITEBACK UNIT
// ----------------------------------------------------------------------------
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

// ----------------------------------------------------------------------------
// 7.PROCESSOR TOP LEVEL ( The Motherboard )
// ----------------------------------------------------------------------------
module Processor_Top (
input wire clk ,
input wire reset ,
input wire load_en ,
input wire [31:0] tb_instr_in ,
output wire [7:0] processor_out
);

// Fetch
reg [5:0] pc_reg ;
wire [31:0] instruction ;

always @ ( posedge clk or posedge reset ) begin
if ( reset ) pc_reg <= 6'b000000 ;
else if (! load_en ) pc_reg <= pc_reg + 1;
end

Fetch_Unit fetch_inst (
.clk ( clk ) , .reset ( reset ) , .load_en ( load_en ) ,
.tb_instr_in ( tb_instr_in ) , .read_addr ( pc_reg ) , .instr_out ( instruction )
);

// Decode
wire [7:0] dec_A , dec_B , reg_data_A , reg_data_B ;
wire [4:0] reg_read_addr_A , reg_read_addr_B ;

Decode_Unit decode_inst (
.instruction ( instruction ) , .A ( dec_A ) , .B ( dec_B ) ,
.reg_data_A_in ( reg_data_A ) , .reg_data_B_in ( reg_data_B ) ,
.reg_read_addr_A ( reg_read_addr_A ) , .reg_read_addr_B ( reg_read_addr_B )
);

// Register File ( Dual Instantiated )
wire [4:0] wb_reg_addr_out ;
wire [7:0] wb_data_out ;
wire wb_reg_wr_en ;

Register_File reg_file_A (
.clk ( clk ) , .write_en ( wb_reg_wr_en ) , .read_addr ( reg_read_addr_A ) ,
.write_addr ( wb_reg_addr_out ) , .data_in ( wb_data_out ) , .data_out ( reg_data_A )
);

Register_File reg_file_B (
.clk ( clk ) , .write_en ( wb_reg_wr_en ) , .read_addr ( reg_read_addr_B ) ,
.write_addr ( wb_reg_addr_out ) , .data_in ( wb_data_out ) , .data_out ( reg_data_B )
);

// ALU
wire [7:0] alu_result ;
ALU alu_inst (
.A ( dec_A ) , .B ( dec_B ) , .opcode ( instruction [31:26]) , .C ( alu_result )
);

// Writeback
wire [7:0] wb_dmem_addr_out ;
wire wb_dmem_wr_en ;

Writeback_Unit wb_inst (
.instruction ( instruction ) , .execution_result ( alu_result ) ,
.data_out ( wb_data_out ) , .reg_addr_out ( wb_reg_addr_out ) ,
.dmem_addr_out ( wb_dmem_addr_out ) , .reg_wr_en ( wb_reg_wr_en ) , .dmem_wr_en ( wb_dmem_wr_en )
);

// Data Memory
wire [7:0] dmem_data_out ;
Data_Memory dmem_inst (
.clk ( clk ) , .write_en ( wb_dmem_wr_en ) , .read_addr ( wb_dmem_addr_out ) ,
.write_addr ( wb_dmem_addr_out ) , .data_in ( wb_data_out ) , .data_out ( dmem_data_out ) ,
.data_out ( dmem_data_out )
);
assign processor_out = dmem_data_out ;

endmodule
