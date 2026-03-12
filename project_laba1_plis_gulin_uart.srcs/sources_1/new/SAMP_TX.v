`timescale 1ns / 1ps

module SAMP_TX(
    input UART_CE, TXCT_R, CLK, RST,
    output TX_CE   
    );
    
    reg [3:0] TX_SAMP_CT;    
    always @(posedge CLK, posedge RST) begin    
    if (RST) TX_SAMP_CT <= 0;    
    else if (TXCT_R) TX_SAMP_CT <= 0;    
    else begin    
        if (UART_CE) begin    
            TX_SAMP_CT = TX_SAMP_CT + 1'b1;        
        end    
    end       
end    
    
assign TX_CE = UART_CE & ~TX_SAMP_CT[3] & TX_SAMP_CT[2] & TX_SAMP_CT[1] & TX_SAMP_CT[0];    
   
endmodule
