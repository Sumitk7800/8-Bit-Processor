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
.write_addr ( wb_dmem_addr_out ) , .data_in ( wb_data_out ) , .data_out ( dmem_data_out )
);
assign processor_out = dmem_data_out ;

endmodule
