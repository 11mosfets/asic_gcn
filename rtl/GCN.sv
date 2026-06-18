`include "transformation_main.sv"
`include "coo_main.sv"
`include "argmax_main.sv"
module GCN
  #(parameter FEATURE_COLS = 96,
    parameter WEIGHT_ROWS = 96,
    parameter FEATURE_ROWS = 6,
    parameter WEIGHT_COLS = 3,
    parameter FEATURE_WIDTH = 5,
    parameter FEATURE_WIDTH_ROW = 3,
    parameter WEIGHT_WIDTH = 5,
    parameter DOT_PROD_WIDTH = 16,
    parameter ADDRESS_WIDTH = 13,
    parameter COUNTER_WEIGHT_WIDTH = $clog2(WEIGHT_COLS),
    parameter COUNTER_FEATURE_WIDTH = $clog2(FEATURE_ROWS),
    parameter MAX_ADDRESS_WIDTH = 2,
    parameter NUM_OF_NODES = 6,			 
    parameter COO_NUM_OF_COLS = 6,			
    parameter COO_NUM_OF_ROWS = 2,			
    parameter COO_BW = $clog2(COO_NUM_OF_COLS)	
)
(
  input logic clk,	// Clock
  input logic reset,	// Reset 
  input logic start,
  input logic [WEIGHT_WIDTH-1:0] data_in [0:WEIGHT_ROWS-1], //FM and WM Data
  input logic [COO_BW - 1:0] coo_in [0:1], //row 0 and row 1 of the COO Stream

  output logic [COO_BW - 1:0] coo_address, // The column of the COO Matrix 
  output logic [ADDRESS_WIDTH-1:0] read_address, // The Address to read the FM and WM Data
  output logic enable_read, // Enabling the Read of the FM and WM Data
  output logic done, // Done signal indicating that all the calculations have been completed
  output logic [MAX_ADDRESS_WIDTH - 1:0] max_addi_answer [0:FEATURE_ROWS - 1] // The answer to the argmax and matrix multiplication 
); 

logic [FEATURE_WIDTH_ROW-1:0] read_row_connect;
logic [DOT_PROD_WIDTH - 1:0] fmwm_output [0:WEIGHT_COLS-1];
logic [FEATURE_WIDTH_ROW - 1:0] read_row_from_arg;
//logic [FEATURE_WIDTH_ROW - 1:0] read_row_from_comb;
logic [DOT_PROD_WIDTH - 1:0] fmwmadj_output [0:WEIGHT_COLS-1];
logic done_trans;
logic done_comb;


transformation_main transtop
(
.clk(clk),
.reset(reset),
.start(start),
.data_in(data_in),
.read_row_tblock(read_row_connect),
.read_address(read_address),
.enable_read(enable_read),
.done_trans(done_trans),
.fm_wm_row_out(fmwm_output)
);

coo_main cootop
(
.clk(clk),
.reset(reset),
.start(start),
.done_trans(done_trans),
.coo_fm_wm_row_out(fmwm_output),
.coo_in(coo_in),
.read_comb_row(read_row_from_arg),
//.read_row_afw_conn(read_row_from_comb),
.coo_fm_wm_adj_out(fmwmadj_output),
.done_comb(done_comb),
.read_row_trans(read_row_connect),
.coo_address(coo_address)
);

argmax_main argmaxtop
(
.clk(clk),
.done_comb(done_comb),
.reset(reset),
.fm_wm_adj_row(fmwmadj_output),
.read_comb_row(read_row_from_arg),
.done(done),
.max_addi_answer(max_addi_answer)
);

endmodule

