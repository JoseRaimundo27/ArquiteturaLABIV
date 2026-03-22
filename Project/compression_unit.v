module compression_unit (
    input  wire        clk,
    input  wire        rst,
	 input  wire 		  key_en,
    input  wire [7:0]  hash_out,
    input  wire [3:0]  comp_ratio,
    output wire [7:0]  key_out,
    output wire        key_ready
);

    // Mock da implementação interna
    reg [7:0] key_out_reg;
    reg       key_ready_reg;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            key_out_reg <= 8'b0;
            key_ready_reg <= 1'b0;
        end else begin
            // Mock: compressão simples baseada no comp_ratio
            key_out_reg <= hash_out >> comp_ratio;
            key_ready_reg <= 1'b1;
        end
    end
    
    assign key_out = key_out_reg;
    assign key_ready = key_ready_reg;

endmodule