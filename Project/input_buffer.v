module input_buffer (
    input  wire        clk,
    input  wire        rst,
    input  wire [7:0]  data_in,
    input  wire        write_en,
    output wire [7:0]  data_out,
    output wire        buf_ready
);

    // Mock da implementação interna
    reg [7:0] data_out_reg;
    reg       buf_ready_reg;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            data_out_reg <= 8'b0;
            buf_ready_reg <= 1'b0;
        end else begin
            data_out_reg <= data_in;
            buf_ready_reg <= write_en;
        end
    end
    
    assign data_out = data_out_reg;
    assign buf_ready = buf_ready_reg;

endmodule