module top (
    output [7:0] LED,
    output TEST,
    input       clk_25mhz /*,

    // AK5558 master
    input       mclk, // 12.288MHz crystal
    input       bick,
    input       lrck,
    input [3:0] sdo_adc0,

    // AK5558 slaves
    input [3:0] sdo_adc1,
    input [3:0] sdo_adc2,

    // AK5558 control signals
    input       adc_pdn, // Power down
    input [3:0] adc_cks, // Clock select
    input [1:0] adc_dif, // Audio format
    input [1:0] adc_tdm, // TDM mode
    input       adc_ldoe, // HPF enable

    // SD Card
    output      sd_clk,
    inout       sd_cmd,
    inout [3:0] sd_dat,
    input       sd_cd
*/
);

wire clk_100mhz;
wire pll_locked;

assign LED[7:0] = 8'b11111111;
assign TEST = clk_100mhz;

pll u_pll (
    .clkin   (clk_25mhz),
    .clkout0 (clk_100mhz),
    .locked  (pll_locked)
);

endmodule