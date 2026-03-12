`timescale 1ns / 1ps

module SAMP_RX(
    input UART_CE, RXCT_R, CLK, RST,
    output RX_CE    
);
    reg [3:0] RX_SAMP_CT;    
    always @(posedge CLK, posedge RST) begin    
    if (RST) RX_SAMP_CT <= 0;    
    else if (RXCT_R) RX_SAMP_CT <= 0;    
    else begin    
        if (UART_CE) begin    
            RX_SAMP_CT = RX_SAMP_CT + 1'b1;        
        end    
    end       
end    
    
assign RX_CE = UART_CE & ~RX_SAMP_CT[3] & RX_SAMP_CT[2] & RX_SAMP_CT[1] & RX_SAMP_CT[0];    

endmodule
