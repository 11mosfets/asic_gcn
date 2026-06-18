module argmax_classifier
#(  parameter MAX_ADDRESS_WIDTH = 2,
    parameter FEATURE_ROWS = 6,
    parameter WEIGHT_COLS = 3,
    parameter DOT_PROD_WIDTH = 16
)

(
input logic clk, 
input logic reset,
input logic [DOT_PROD_WIDTH-1:0] fm_wm_adj_argmax_in [0:WEIGHT_COLS-1],
input logic done_comb,
input logic [2:0] read_comb_row,

output logic [MAX_ADDRESS_WIDTH - 1:0] max_addi_answer [0:FEATURE_ROWS-1]
);

logic [MAX_ADDRESS_WIDTH - 1:0] argout_node  [0:FEATURE_ROWS-1];
logic [MAX_ADDRESS_WIDTH - 1:0] temp;

always@(posedge clk or posedge reset) begin

	if(reset) begin
		argout_node[0] <= 2'b00;
		argout_node[1] <= 2'b00;
		argout_node[2] <= 2'b00;
		argout_node[3] <= 2'b00;
		argout_node[4] <= 2'b00;
		argout_node[5] <= 2'b00;
		temp = 2'b00;
	end
	else if (done_comb && !(read_comb_row == 3'b111)) begin
	
		if(fm_wm_adj_argmax_in[0] >= fm_wm_adj_argmax_in[1] && fm_wm_adj_argmax_in[0] >= fm_wm_adj_argmax_in[2]) begin
		temp = 2'b00;
		end 
		else if(fm_wm_adj_argmax_in[1] >= fm_wm_adj_argmax_in[0] && fm_wm_adj_argmax_in[1] >= fm_wm_adj_argmax_in[2]) begin
		temp = 2'b01;
		end
		else if(fm_wm_adj_argmax_in[2] >= fm_wm_adj_argmax_in[0] && fm_wm_adj_argmax_in[2] >= fm_wm_adj_argmax_in[1]) begin
		temp = 2'b10;
		end
		else begin
		temp = 2'b00;
		end
		argout_node[read_comb_row] <= temp;
	end
end
assign max_addi_answer = argout_node;

endmodule
	
		



