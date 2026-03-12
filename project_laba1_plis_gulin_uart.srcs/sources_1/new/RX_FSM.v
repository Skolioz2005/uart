`timescale 1ns / 1ps

module RX_FSM(
    input RXD_RG,
    input clk,
    input rst,
    input RX_CE,
    output reg [9:0] RX_DATA_T,
    output reg RX_DATA_EN
    );
     
    localparam IDLE = 0;
    localparam RSTRB = 1;
    localparam RDT = 2;
    localparam RPARB = 3;
    localparam RSTB1 = 4;
    localparam RSTB2 = 5;
    localparam WEND = 6;
        
    reg [2:0] RX_DATA_CT; 
    reg [2:0] state;
    reg RXCT_R;
    
initial begin
    state <= IDLE;
    RX_DATA_EN <= 1'b0;
    RX_DATA_T <= 10'h0000;
    RX_DATA_CT <= {3{1'b0}};
    RXCT_R <= 1'b1;
end    
    
    always @(posedge clk) begin
    case(state)
        IDLE:begin
            if (~RXD_RG) begin
                 RX_DATA_EN <= 1'b0;   
                 RX_DATA_T[9] <= 1'b0;
                 RXCT_R <= 1'b0;
                 state <= RSTRB;   
            end
            else RX_DATA_EN <= 1'b0;
        end
        RSTRB:begin
            if (RX_CE) begin
                if (RXD_RG) begin
                    RXCT_R <= 1'b1;
                    state <= IDLE;
                end    
            end
            else state <= RDT;   
        end
        RDT:begin
            if (RX_CE) begin
                RX_DATA_T [7:0] <= {RXD_RG,RX_DATA_T[7:1]};
                RX_DATA_CT <= RX_DATA_CT + 1'b1;
            end
            if (RX_DATA_CT == 3'h7) state <= RPARB;     
        end
        RPARB:begin
            if (RX_CE) begin
                RX_DATA_T[8] <= (RXD_RG ^ 1'b1);
            end
        end
        RSTB1:begin
            if (RX_CE) begin
                RX_DATA_T[9] <= ~RXD_RG;
                state <= RSTB2;
            end
        end
        RSTB2:begin
            if (RX_CE) begin
                if (RXD_RG) begin
                    RX_DATA_EN <=1'b1;
                    RXCT_R <=1'b1;
                    state <= IDLE;
                end
            end
            else begin
                RX_DATA_T[9] <= 1'b1;
                state <= WEND;
            end
        end
        WEND:begin
             if (RXD_RG) begin
                    RX_DATA_EN <=1'b1;
                    RXCT_R <=1'b1;
                    state <= IDLE;
             end
        end
    endcase
    end      
    
endmodule
