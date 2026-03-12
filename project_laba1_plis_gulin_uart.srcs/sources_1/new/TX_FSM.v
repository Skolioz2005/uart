`timescale 1ns / 1ps

module TX_FSM(
    input clk,
    input rst,
    input UART_CE,
    input TX_CE,
    input TX_DRY_T,
    input [7:0] TX_DATA_R,
    output TX_RDY_R,
    output TXCT_R,
    output TXD
    );
    
    reg TX_DATA;
    reg TX_PAR_BIT_RG;
    reg TX_DATA_CT;    
    
initial begin
    TX_DATA <=8'h00;
    TX_PAR_BIT_RG <= 1'b0;
        
end    
    
endmodule
