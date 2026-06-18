module feature_counter
#(
    parameter FEATURE_ROWS = 6,
    parameter WEIGHT_COLS = 3,
    parameter COUNTER_WEIGHT_WIDTH = $clog2(WEIGHT_COLS),
    parameter COUNTER_FEATURE_WIDTH = $clog2(FEATURE_ROWS)
)
(
    input  logic clk, 
    input  logic reset, 
    input  logic enable_featurectr, 
    output logic [COUNTER_FEATURE_WIDTH-1:0] int_fc
);

    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            int_fc <= '0;
        end
        else if (enable_featurectr) begin
            if (int_fc == FEATURE_ROWS - 1) begin
                int_fc <= '0;   
            end
            else begin
                int_fc <= int_fc + 1;
            end
        end
    end

endmodule

