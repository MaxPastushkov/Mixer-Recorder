// ECP5 blackbox stubs for linting only — not used during synthesis
`ifndef SYNTHESIS

module EHXPLLL #(
    parameter PLLRST_ENA        = "DISABLED",
    parameter INTFB_WAKE        = "DISABLED",
    parameter STDBY_ENABLE      = "DISABLED",
    parameter DPHASE_SOURCE     = "DISABLED",
    parameter OUTDIVIDER_MUXA   = "DIVA",
    parameter OUTDIVIDER_MUXB   = "DIVB",
    parameter OUTDIVIDER_MUXC   = "DIVC",
    parameter OUTDIVIDER_MUXD   = "DIVD",
    parameter CLKI_DIV          = 1,
    parameter CLKOP_ENABLE      = "ENABLED",
    parameter CLKOP_DIV         = 1,
    parameter CLKOP_CPHASE      = 0,
    parameter CLKOP_FPHASE      = 0,
    parameter FEEDBK_PATH       = "CLKOP",
    parameter CLKFB_DIV         = 1
) (
    input  RST,
    input  STDBY,
    input  CLKI,
    output CLKOP,
    input  CLKFB,
    output CLKINTFB,
    input  PHASESEL0,
    input  PHASESEL1,
    input  PHASEDIR,
    input  PHASESTEP,
    input  PHASELOADREG,
    input  PLLWAKESYNC,
    input  ENCLKOP,
    output LOCK
);
endmodule

`endif