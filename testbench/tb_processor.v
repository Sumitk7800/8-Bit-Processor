`timescale 1ns / 1ps

module tb_processor () ;

// 1.Declare Testbench Signals
reg clk ;
reg reset ;
reg load_en ;
reg [31:0] tb_instr_in ;
wire [7:0] processor_out ;

// 2.Instantiate the Top - Level Processor
Processor_Top uut (
.clk ( clk ) ,
.reset ( reset ) ,
.load_en ( load_en ) ,
.tb_instr_in ( tb_instr_in ) ,
.processor_out ( processor_out )
);

// 3.Generate the Clock (10 ns period )
always #5 clk = ~ clk ;

// 4.Main Test Sequence for (A <<2) + (B <<3)
initial begin
// Initialize to safe values
clk = 0;
reset = 1;
load_en = 0;
tb_instr_in = 32'h00000000 ;

// Wait 20 ns to hold processor in reset state
#20;

// Release Reset
reset = 0;

// --- PHASE 1: LOAD INSTRUCTIONS ---
load_en = 1;

// Load Variables ( A = 3 , B     = 2)   and Shift   Amounts (2 and 3)
tb_instr_in = 32'h00200003 ;    #10;   // 1.MOV   R1 , #3 ( A )
tb_instr_in = 32'h00400002 ;    #10;   // 2.MOV   R2 , #2 ( B )
tb_instr_in = 32'h00600002 ;    #10;   // 3.MOV   R3 , #2 ( Shift for A )
tb_instr_in = 32'h00800003 ;    #10;   // 4.MOV   R4 , #3 ( Shift for B )

// Perform Shifts
tb_instr_in = 32'h3C050023 ; #10; // 5.LLSH R5 , R1 , R3 ( A << 2)
tb_instr_in = 32'h3C060044 ; #10; // 6.LLSH R6 , R2 , R4 ( B << 3)

// Add and Store
tb_instr_in = 32'h100700A6 ; #10; // 7.ADD R7 , R5 , R6
tb_instr_in = 32'h0CC80007 ; #10; // 8.STORE [50] , R7

// --- PHASE 2: EXECUTE ---
load_en = 0;
tb_instr_in = 32'h00000000 ; // Clear the input bus

// Wait for pipeline to finish executing all instructions
#150;

// End the simulation
$finish ;
end

// 5.VCD Dump for Waveform Viewer
initial begin
$dumpfile ( "dump.vcd" ) ;
$dumpvars (0 , tb_processor ) ;
end

endmodule
