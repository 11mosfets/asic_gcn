module coo_address
#(
    parameter COO_NUM_OF_COLS = 6,			
    parameter COO_NUM_OF_ROWS = 2,
    parameter COO_BW = $clog2(COO_NUM_OF_COLS),
    parameter FEATURE_ROWS = 6,
    parameter WEIGHT_COLS = 3,
    parameter DOT_PROD_WIDTH = 16,
    parameter ADDRESS_WIDTH = 13,
    parameter WEIGHT_WIDTH = $clog2(WEIGHT_COLS),
    parameter FEATURE_WIDTH = $clog2(FEATURE_ROWS)
)

(
input logic done_trans, 
input logic [COO_BW - 1:0] coo_in [0:1], 
input logic [DOT_PROD_WIDTH - 1:0] fm_wm_row_out_addr1  [0:WEIGHT_COLS-1],
input logic [DOT_PROD_WIDTH - 1:0] fm_wm_adj_out_addr2 [0:WEIGHT_COLS-1],
input logic [FEATURE_WIDTH-1:0] read_comb_row, 
input logic [COO_BW - 1:0] coo_address,
input logic sel,

output logic write_enable,
output logic [FEATURE_WIDTH - 1:0] read_row_fw,
output logic [2:0] read_row_afw,
output logic [FEATURE_WIDTH - 1:0] read_select,
output logic [DOT_PROD_WIDTH - 1:0] addr_out [0:WEIGHT_COLS-1],
output logic done_comb
);

logic [COO_BW - 1:0] coo_n1;
logic [COO_BW - 1:0] coo_n2;

assign write_enable = (!done_comb && done_trans) ? 1 : 0;
assign done_comb = (sel == 1'b1 && coo_address == 3'b101) ? 1 : 0;
assign read_select = (!done_comb && done_trans) ? read_row_afw : read_comb_row;

always_comb begin

if (coo_address <= 3'b101) begin
    if (!sel) begin
        coo_n1 = coo_in[0];
    end else begin
        coo_n1 = coo_in[1];
    end
end else begin
    if (!sel) begin
        coo_n1 = coo_in[0];
    end else begin
        coo_n1 = coo_in[1];
    end
end

read_row_fw = coo_n1 - 1;

if (coo_address <= 3'b101) begin
    if (!sel) begin
        coo_n2 = coo_in[1];
    end else begin
        coo_n2 = coo_in[0];
    end
end else begin
    if (!sel) begin
        coo_n2 = coo_in[1];
    end else begin
        coo_n2 = coo_in[0];
    end
end

read_row_afw = coo_n2 - 1;


end


always_comb begin
for (int i = 0; i < 3; i = i + 1) begin
addr_out[i] <= fm_wm_row_out_addr1[i] + fm_wm_adj_out_addr2[i];
end

end
endmodule












