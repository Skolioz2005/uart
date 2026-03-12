`timescale 1ns / 1ps

module sync (
    input   RXD,    
    input   CLK,   
    input   RST,    
    output  RXD_RG 
);
reg rxd_rg1;
reg rxd_rg2;
// Первый триггер
always @(posedge CLK or posedge RST) begin
    if (RST)
        rxd_rg1 <= 1'b1;      
    else
        rxd_rg1 <= RXD;
end
// Второй триггер
always @(posedge CLK or posedge RST) begin
    if (RST)
        rxd_rg2 <= 1'b1;      
    else
        rxd_rg2 <= rxd_rg1;
end

assign RXD_RG = rxd_rg2;

endmodule
