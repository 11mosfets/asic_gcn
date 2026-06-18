`include "Scratch_Pad.sv"
`include "vector_multiplier.sv"
`include "Transformation_FSM.sv"
`include "feature_counter.sv"
`include "weight_counter.sv"
`include "Matrix_FM_WM_Memory.sv"
`include "read_address.sv"
module transformation_main 
#(  parameter FEATURE_COLS = 96,
    parameter WEIGHT_ROWS = 96,
    parameter FEATURE_ROWS = 6,
    parameter WEIGHT_COLS = 3,
    parameter FEATURE_WIDTH = 5,
    parameter WEIGHT_WIDTH = 5,
    parameter DOT_PROD_WIDTH = 16,
    parameter ADDRESS_WIDTH = 13,
    parameter COUNTER_WEIGHT_WIDTH = $clog2(WEIGHT_COLS),
    parameter COUNTER_FEATURE_WIDTH = $clog2(FEATURE_ROWS),
    parameter NUM_OF_NODES = 6,			 
    parameter COO_NUM_OF_COLS = 6,			
    parameter COO_NUM_OF_ROWS = 2,			
    parameter COO_BW = $clog2(COO_NUM_OF_COLS),
    parameter MAX_ADDRESS_WIDTH = 2,
    parameter HALF_CLOCK_CYCLE = 5
)

(
input logic clk,	// Clock
input logic reset,	// Reset
input logic start,
input logic [WEIGHT_WIDTH-1:0] data_in [0:WEIGHT_ROWS-1], //FM and WM Data
input logic [3-1:0] read_row_tblock,

output logic [ADDRESS_WIDTH-1:0] read_address, // The Address to read the FM and WM Data
output logic enable_read, // Enabling the Read of the FM and WM Data
output logic done_trans, // Done signal indicating that all the calculations have been completed
output logic [DOT_PROD_WIDTH - 1:0] fm_wm_row_out  [0:WEIGHT_COLS-1]
);


logic [COUNTER_WEIGHT_WIDTH-1:0] weight_count_conn;
logic [COUNTER_FEATURE_WIDTH-1:0] feature_count_conn;
logic en_wr_prod;
logic en_wr;
logic en_sp;
logic en_wc;
logic en_fc;
logic read_f_or_w;
logic [WEIGHT_WIDTH-1:0] w_col_in [0:WEIGHT_ROWS-1];
logic [WEIGHT_WIDTH-1:0] w_col_out [0:WEIGHT_ROWS-1];
logic [2:0] write_row_conn;
logic [1:0] write_col_conn;
logic [DOT_PROD_WIDTH - 1:0] fmwm_input;

Transformation_FSM transf (
.clk(clk),
.reset(reset),
.weight_count(weight_count_conn),
.feature_count(feature_count_conn),
.start(start),
.enable_write_fm_wm_prod(en_wr_prod),
.enable_read(enable_read),
.enable_write(en_wr),
.enable_scratch_pad(en_sp),
.enable_weight_counter(en_wc),
.enable_feature_counter(en_fc),
.read_feature_or_weight(read_f_or_w),
.done(done_trans) 

);


Scratch_Pad schpd (

.clk(clk),
.reset(reset),
.write_enable(en_sp),
.weight_col_in(data_in),
.weight_col_out(w_col_out)

);

weight_counter wgtcnt (

.clk(clk),
.reset(reset),
.enable_weightctr(en_wc),
.w_count(weight_count_conn)

);

feature_counter ftcnt (

.clk(clk),
.reset(reset),
.enable_featurectr(en_fc),
.int_fc(feature_count_conn)

);

read_address rdaddr (

.read_f_or_w(read_f_or_w),
.feature_cnt(feature_count_conn),
.weight_cnt(weight_count_conn),
.read_address(read_address)

);


Matrix_FM_WM_Memory fwwm (

.clk(clk),
.rst(reset),
.write_row(feature_count_conn),
.write_col(weight_count_conn),
.read_row(read_row_tblock),
.wr_en(en_wr_prod),
.fm_wm_in(fmwm_input),
.fm_wm_row_out(fm_wm_row_out)

);

vector_multiplier vctprod (

.data_in(data_in),
.weight_col_out(w_col_out),
.fm_wm_in(fmwm_input)

);


endmodule




