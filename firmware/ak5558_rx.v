module ak5558_rx (
    input       bick,
    input       lrck,
    input       rst,
    input [3:0] sdo,       // SDO1..SDO4
    output reg  [3:0] ch_data_l [31:0],
    output reg  [3:0] ch_data_r [31:0],
    output reg        frame_valid
);

    reg rst_ff1;
    reg rst_ff2;

    reg [5:0] cnt_l = 6'b0;
    reg [5:0] cnt_r = 6'b0;

    assign frame_valid = (cnt_l == 32) & (cnt_r == 32);

    always @(posedge bick) begin

        if (!rst_ff2) begin
            if (lrck) begin
                ch_data_l[0] <= sdo; // Left
                cnt_l <= cnt_l + 1'b1;
            end else begin
                ch_data_r[0] <= sdo; // Right
                cnt_r <= cnt_r + 1'b1;
            end
        end

        // CDC from sysclk to BICK
        rst_ff1 <= rst;
        rst_ff2 <= rst_ff1;

        if (rst_ff2) begin
            cnt_l <= 6'b0;
            cnt_r <= 6'b0;
        end
    end

   

    // Implement reset for all 8 registers
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin
            always @(posedge bick) begin
                if (rst_ff2) begin
                    ch_data_l[i] <= 4'b0;
                    ch_data_r[i] <= 4'b0;
                end
            end
        end
    endgenerate

    generate
        for (i = 1; i < 32; i = i + 1) begin
            always @(posedge bick) begin
                if (!rst_ff2) begin
                    if (lrck)
                        ch_data_l[i] <= ch_data_l[i - 1];
                    else
                        ch_data_r[i] <= ch_data_r[i - 1];
                end
            end
        end
    endgenerate

endmodule