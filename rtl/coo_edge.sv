module coo_edge
#(  parameter COO_NUM_OF_COLS = 6,			
    parameter COO_NUM_OF_ROWS = 2,			
    parameter COO_BW = $clog2(COO_NUM_OF_COLS)
)

(input logic clk, input logic reset, input select_line, input logic done_trans, output logic [COO_BW - 1:0] coo_address);

logic [2:0] int_col;

always@(posedge clk or posedge reset) begin
	if(reset) begin
		int_col <= 3'b000;
	end
	else begin 
		if (done_trans) begin
    			if (!((select_line == 1'b1) && (int_col == 3'b101))) begin
        			if (int_col == 3'b101) begin
            				int_col <= 3'b000;
        			end else begin
            				int_col <= int_col + 3'b001;
        			end
   			 end
		end

	end

end
assign coo_address = int_col;
endmodule
