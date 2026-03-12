`timescale 1ns / 1ps

module CLK_DIVIDER # (
    parameter MOD =  6944      //100*10^6 / (8*1800)
    )
    (
    input wire clk_in, // Входной тактовый сигнал
    input wire reset, // Сигнал сброcа
    output reg clk_out // Выходной сигнал после деления частоты
    );
    
    reg [$clog2(MOD) - 1 : 0] divider_counter; // Внутренний регистр счетчик
    
    initial begin
        clk_out = 1'b0;
        divider_counter = {($clog2(MOD)){1'b0}};
    end
    
    always @(posedge clk_in) begin
        if (reset) begin
            clk_out <= 1'b0;
            divider_counter <= {($clog2(MOD)){1'b0}};
        end else begin
            if (divider_counter == MOD - 1) begin
                clk_out <= 1'b1;
                divider_counter <= {($clog2(MOD)){1'b0}};
            end else begin
                clk_out <= 1'b0;
                divider_counter <= divider_counter + 1'b1;
            end
        end
    end
    
endmodule