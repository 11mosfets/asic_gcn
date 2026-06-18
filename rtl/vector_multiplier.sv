module vector_multiplier (
    input logic [4:0] data_in [0:95], 
    input logic [4:0] weight_col_out [0:95], 
    output logic [15:0] fm_wm_in
);

logic [15:0] Res [0:95];
logic [15:0] Add [1:16];

    always_comb begin
        // Multiply each pair
        for (int k = 0; k < 96; k = k + 1) begin
            Res[k] = data_in[k] * weight_col_out[k];
        end
        
        // Group into 16 groups (6 elements each, except last group)
        Add[1] = Res[0] + Res[1] + Res[2] + Res[3] + Res[4] + Res[5];
        Add[2] = Res[6] + Res[7] + Res[8] + Res[9] + Res[10] + Res[11];
        Add[3] = Res[12] + Res[13] + Res[14] + Res[15] + Res[16] + Res[17];
        Add[4] = Res[18] + Res[19] + Res[20] + Res[21] + Res[22] + Res[23];
        
        Add[5] = Res[24] + Res[25] + Res[26] + Res[27] + Res[28] + Res[29];
        Add[6] = Res[30] + Res[31] + Res[32] + Res[33] + Res[34] + Res[35];
        Add[7] = Res[36] + Res[37] + Res[38] + Res[39] + Res[40] + Res[41];
        Add[8] = Res[42] + Res[43] + Res[44] + Res[45] + Res[46] + Res[47];
        
        Add[9] = Res[48] + Res[49] + Res[50] + Res[51] + Res[52] + Res[53];
        Add[10] = Res[54] + Res[55] + Res[56] + Res[57] + Res[58] + Res[59];
        Add[11] = Res[60] + Res[61] + Res[62] + Res[63] + Res[64] + Res[65];
        Add[12] = Res[66] + Res[67] + Res[68] + Res[69] + Res[70] + Res[71];
        
        Add[13] = Res[72] + Res[73] + Res[74] + Res[75] + Res[76] + Res[77];
        Add[14] = Res[78] + Res[79] + Res[80] + Res[81] + Res[82] + Res[83];
        Add[15] = Res[84] + Res[85] + Res[86] + Res[87] + Res[88] + Res[89];
        Add[16] = Res[90] + Res[91] + Res[92] + Res[93] + Res[94] + Res[95];
    end

assign fm_wm_in = 
    Add[1] + Add[2] + Add[3] + Add[4] + Add[5] + Add[6] + Add[7] + Add[8] +
    Add[9] + Add[10] + Add[11] + Add[12] + Add[13] + Add[14] + Add[15] + Add[16];

endmodule

