module argmax_node
#(  parameter FEATURE_ROWS = 6,
    parameter WEIGHT_COLS = 3,
    parameter DOT_PROD_WIDTH = 16,
    parameter WEIGHT_WIDTH = $clog2(WEIGHT_COLS),
    parameter FEATURE_WIDTH = $clog2(FEATURE_ROWS)
)

(input logic clk, input logic reset, input logic done_comb, output logic [2:0] read_comb_row, output logic done);

logic [2:0] in_argc;



always @(posedge clk or posedge reset) begin
    if (reset) begin
        in_argc <= 3'b000;
    end else begin
        if (done_comb) begin
            if (read_comb_row != 3'b111) begin
                in_argc <= in_argc + 3'b001;
            end
            
        end
    end
end
assign read_comb_row = in_argc;
always_comb begin
    if (read_comb_row == 3'b111) begin
        done = 1'b1;
    end else begin
        done = 1'b0;
    end
end
endmodule
