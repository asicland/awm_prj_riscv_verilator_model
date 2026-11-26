module ip_xrst_convert_to_reset (
    input  wire i_ext_reset,
    output wire o_reset_sw
);

    assign o_reset_sw = i_ext_reset;

endmodule
