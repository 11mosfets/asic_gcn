module read_address
#(  parameter FEATURE_ROWS = 6,
    parameter WEIGHT_COLS = 3,
    parameter COUNTER_WEIGHT_WIDTH = $clog2(WEIGHT_COLS),
    parameter COUNTER_FEATURE_WIDTH = $clog2(FEATURE_ROWS)
)

(
input logic read_f_or_w, 
input logic [COUNTER_FEATURE_WIDTH-1:0] feature_cnt, 
input logic [COUNTER_WEIGHT_WIDTH-1:0] weight_cnt, 

output logic [12:0] read_address
);

logic [12:0] in_add;

always_comb begin 

if(read_f_or_w) begin 
	in_add = feature_cnt + 13'b10_0000_0000;
end
else begin
	in_add = weight_cnt;
end

end

assign read_address = in_add;

endmodule





