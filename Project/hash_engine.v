module hash_engine (
    input  wire        clk,
    input  wire        rst,
	 input  wire			hash_en,
    input  wire [7:0]  data_out,
    input  wire [7:0]  seed,
    output wire [7:0]  hash_out,
    output wire        hash_done
);

    // Mock da implementação interna
    reg [7:0] hash_out_reg;
    reg       hash_done_reg;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            hash_out_reg <= 8'b0;
            hash_done_reg <= 1'b0;
        end else begin
            // Mock: apenas combina data_out e seed
            hash_out_reg <= data_out ^ seed;
            hash_done_reg <= 1'b1;
        end
    end
    
    assign hash_out = hash_out_reg;
    assign hash_done = hash_done_reg;

endmodule