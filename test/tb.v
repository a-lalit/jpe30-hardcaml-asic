`default_nettype none
`timescale 1ns / 1ps

// Official Tiny Tapeout testbench wrapper for JPE-3.0 (tt_um_jpe30)
// Supports both RTL and GATES=yes Gate-Level Simulation (with VPWR/VGND supply rails).
module tb ();
    reg        clk;
    reg        rst_n;
    reg        ena;
    reg  [7:0] ui_in;
    reg  [7:0] uio_in;
    wire [7:0] uo_out;
    wire [7:0] uio_out;
    wire [7:0] uio_oe;

`ifdef USE_POWER_PINS
    wire VPWR = 1'b1;
    wire VGND = 1'b0;
`endif

    tt_um_jpe30 user_project (
`ifdef USE_POWER_PINS
        .VPWR   (VPWR),
        .VGND   (VGND),
`endif
        .ui_in  (ui_in),
        .uo_out (uo_out),
        .uio_in (uio_in),
        .uio_out(uio_out),
        .uio_oe (uio_oe),
        .ena    (ena),
        .clk    (clk),
        .rst_n  (rst_n)
    );
endmodule
