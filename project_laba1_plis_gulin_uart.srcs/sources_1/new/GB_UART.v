`timescale 1ns / 1ps

module GB_UART(
    input clk, rst, rxd,
    output RX_DATA_EN, TX_RDY_T
    );

    wire RXD_RG;
    wire UART_CE;
    wire RXCT_R;
    wire RX_CE;
    reg [9:0] RX_DATA_T;

sync sync1 (
    .RXD(rxd),    
    .CLK(clk),   
    .RST(rst),    
    .RXD_RG(RXD_RG) 
);    

CLK_DIVIDER#(.MOD(3472) ) divider 
    (
    .clk_in(clk),
    .reset(rst), 
    .clk_out(UART_CE) 
    );
 
SAMP_RX (
    .UART_CE(UART_CE),
    .RXCT_R(RXCT_R),
    .CLK(clk),
    .RST(rst),
    .RX_CE(RX_CE)
);
   
RX_FSM(
   .RXD_RG(RXD_RG),
   .clk(clk),
   .rst(rst),
   .RX_CE(RX_CE),
   .RX_DATA_T(RX_DATA_T),
   .RX_DATA_EN(RX_DATA_EN)
    );   
   
endmodule
