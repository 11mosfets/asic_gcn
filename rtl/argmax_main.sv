`include "argmax_classifier.sv"
`include "argmax_node.sv"

module argmax_main
#(  parameter MAX_ADDRESS_WIDTH = 2,
    parameter FEATURE_ROWS = 6,
    parameter WEIGHT_COLS = 3,
    parameter DOT_PROD_WIDTH = 16,
    parameter WEIGHT_WIDTH = $clog2(WEIGHT_COLS),
    parameter FEATURE_WIDTH = $clog2(FEATURE_ROWS)
)

(
input logic clk,
input logic done_comb, 
input logic reset, 
input logic [DOT_PROD_WIDTH - 1:0] fm_wm_adj_row [0:WEIGHT_COLS-1],

output logic [FEATURE_WIDTH-1:0] read_comb_row, 
output logic done, 
output logic [MAX_ADDRESS_WIDTH - 1:0] max_addi_answer [0:FEATURE_ROWS - 1]

);

argmax_classifier argmax_class
(
.clk(clk),
.reset(reset),
.fm_wm_adj_argmax_in(fm_wm_adj_row),
.done_comb(done_comb),
.read_comb_row(read_comb_row),
.max_addi_answer(max_addi_answer)
);

argmax_node argmax_nodes 
(
.clk(clk),
.reset(reset),
.done_comb(done_comb),
.done(done),
.read_comb_row(read_comb_row)
);

endmodule
