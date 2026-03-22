module control_unit (
    input  wire        clk,
    input  wire        reset,
    input  wire        start,
    input  wire        buf_ready,
	 input  wire			seed_ready,
    input  wire        hash_done,
    input  wire        key_ready,
    output reg         ctrl_buf_rd,
	 output reg			  ctrl_seed_en,
    output reg         ctrl_hash_en,
    output reg         ctrl_comp_en,
    output reg         ctrl_out_en,
    output reg         error_flag
);

    // Mock da implementação interna - FSM simples
    reg [2:0] state, next_state;
    
    // Estados possíveis
    localparam IDLE     = 3'b000;
    localparam READ_BUF = 3'b001;
    localparam HASH     = 3'b010;
    localparam COMPRESS = 3'b011;
    localparam OUTPUT   = 3'b100;
    localparam ERROR    = 3'b101;
    
    // Lógica de próximo estado
    always @(*) begin
        next_state = state;
        case (state)
            IDLE: begin
                if (start)
                    next_state = READ_BUF;
                else
                    next_state = IDLE;
            end
            
            READ_BUF: begin
                if (buf_ready)
                    next_state = HASH;
                else
                    next_state = READ_BUF;
            end
            
            HASH: begin
                if (hash_done)
                    next_state = COMPRESS;
                else
                    next_state = HASH;
            end
            
            COMPRESS: begin
                if (key_ready)
                    next_state = OUTPUT;
                else
                    next_state = COMPRESS;
            end
            
            OUTPUT: begin
                next_state = IDLE;
            end
            
            ERROR: begin
                if (reset)
                    next_state = IDLE;
                else
                    next_state = ERROR;
            end
            
            default: next_state = IDLE;
        endcase
    end
    
    // Lógica de estado atual
    always @(posedge clk or posedge reset) begin
        if (reset)
            state <= IDLE;
        else
            state <= next_state;
    end
    
    // Lógica de saída
    always @(*) begin
        // Valores padrão
        ctrl_buf_rd   = 1'b0;
        ctrl_hash_en  = 1'b0;
        ctrl_comp_en  = 1'b0;
        ctrl_out_en   = 1'b0;
        error_flag    = 1'b0;
        
        case (state)
            IDLE: begin
                // Nenhum sinal ativo
            end
            
            READ_BUF: begin
                ctrl_buf_rd = 1'b1;
            end
            
            HASH: begin
                ctrl_hash_en = 1'b1;
            end
            
            COMPRESS: begin
                ctrl_comp_en = 1'b1;
            end
            
            OUTPUT: begin
                ctrl_out_en = 1'b1;
            end
            
            ERROR: begin
                error_flag = 1'b1;
            end
        endcase
    end

endmodule