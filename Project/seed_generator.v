module seed_generator (
    input  wire        clk,
    input  wire        rst,
    input  wire        seed_load,
    input  wire [7:0]  seed_data,
	 input wire				seed_en,
    output wire [7:0]  seed,
    output wire        seed_ready
);

    // Mock da implementação interna
    reg [7:0] seed_reg;
    reg       seed_ready_reg;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            seed_reg <= 8'b0;
            seed_ready_reg <= 1'b0;
        end else if (seed_load) begin
            seed_reg <= seed_data;
            seed_ready_reg <= 1'b1;
        end else begin
            seed_ready_reg <= 1'b0;
        end
    end
    
    assign seed = seed_reg;
    assign seed_ready = seed_ready_reg;

endmodule