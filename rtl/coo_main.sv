`include "Matrix_FM_WM_ADJ_Memory.sv"
`include "coo_address.sv"
`include "coo_edge.sv"
`include "coo_node.sv"

module coo_main
#(  parameter FEATURE_COLS = 96,
    parameter WEIGHT_ROWS = 96,
    parameter FEATURE_ROWS = 6,
    parameter WEIGHT_COLS = 3,
    parameter FEATURE_WIDTH = 3,
    parameter WEIGHT_WIDTH = 2,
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
input logic clk,	
input logic reset,	
input logic start,
input logic done_trans, 
input logic [DOT_PROD_WIDTH - 1:0] coo_fm_wm_row_out  [0:WEIGHT_COLS-1],
input logic [COO_BW - 1:0] coo_in [0:1],
input logic [FEATURE_WIDTH - 1:0] read_comb_row,

output logic [DOT_PROD_WIDTH - 1:0] coo_fm_wm_adj_out [0:WEIGHT_COLS-1],
output logic done_comb,
output logic [FEATURE_WIDTH-1:0] read_row_trans,
output logic [COO_BW - 1:0] coo_address 
);


logic write_en;
logic sel_flip;
logic [FEATURE_WIDTH - 1:0] read_sel_muxout;
logic [DOT_PROD_WIDTH - 1:0] fb_from_addr [0:WEIGHT_COLS-1];
logic [FEATURE_WIDTH - 1:0] read_row_afw_conn;

coo_address coo_add (

.done_trans(done_trans),
.coo_in(coo_in),
.fm_wm_row_out_addr1(coo_fm_wm_row_out),
.fm_wm_adj_out_addr2(coo_fm_wm_adj_out),
.read_comb_row(read_comb_row),
.write_enable(write_en),
.coo_address(coo_address),
.sel(sel_flip),
.read_row_fw(read_row_trans),
.read_row_afw(read_row_afw_conn),
.read_select(read_sel_muxout),
.addr_out(fb_from_addr),
.done_comb(done_comb)
);


coo_edge coo_edges (

.clk(clk),
.reset(reset),
.done_trans(done_trans),
.select_line(sel_flip),
.coo_address(coo_address)
);

coo_node coo_nodes (

.clk(clk),
.reset(reset),
.done_trans(done_trans),
.coo_counter(coo_address),
.sel(sel_flip)
);


Matrix_FM_WM_ADJ_Memory coo_adj_mem (

.clk(clk),
.rst(reset),
.write_row(read_sel_muxout),
.read_row(read_sel_muxout),
.wr_en(write_en),
.fm_wm_adj_row_in(fb_from_addr),
.fm_wm_adj_out(coo_fm_wm_adj_out)
);

endmodule
