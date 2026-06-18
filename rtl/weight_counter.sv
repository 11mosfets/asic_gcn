module weight_counter
#(  
    parameter FEATURE_ROWS = 6,
    parameter WEIGHT_COLS = 3,
    parameter COUNTER_WEIGHT_WIDTH = $clog2(WEIGHT_COLS),
    parameter COUNTER_FEATURE_WIDTH = $clog2(FEATURE_ROWS)
)
(
    input logic clk, 
    input logic reset, 
    input logic enable_weightctr,
    output logic [COUNTER_WEIGHT_WIDTH-1:0] w_count
);

logic [COUNTER_WEIGHT_WIDTH-1:0] int_wc;

always_ff @(posedge clk or posedge reset) begin
    if (reset) begin
        int_wc <= '0;
    end
    else if (enable_weightctr) begin
        if (int_wc == WEIGHT_COLS - 1)
            int_wc <= '0;
        else
            int_wc <= int_wc + 1;
    end
end

assign w_count = int_wc;

endmodule

