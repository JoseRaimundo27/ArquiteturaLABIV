module output_interface (
    input  wire        clk,
    input  wire        rst,
    input  wire [7:0]  key_out,
    input  wire        ctrl_out_en,
    output reg  [7:0]  secret_key,
    output reg         out_valid
);

    // Mock da implementação interna
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            secret_key <= 8'b0;
            out_valid  <= 1'b0;
        end else if (ctrl_out_en) begin
            secret_key <= key_out;
            out_valid  <= 1'b1;
        end else begin
            out_valid  <= 1'b0;
        end
    end

endmodule