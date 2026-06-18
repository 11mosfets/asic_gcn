module coo_node (input logic clk, 
			input logic reset, 
			input logic done_trans, 
 			input logic [2:0] coo_counter,
			output logic sel);

logic int_row;

always@(posedge clk or posedge reset) begin
	if ( reset) begin

		int_row <= 1'b0;

	end
	else begin

		if (done_trans && !int_row) begin
    			if (coo_counter == 3'b101) begin
        			int_row <= 1'b1;
    			end else begin
        			int_row <= 1'b0;
    			end
		end

	end
end

assign sel = int_row;

endmodule

