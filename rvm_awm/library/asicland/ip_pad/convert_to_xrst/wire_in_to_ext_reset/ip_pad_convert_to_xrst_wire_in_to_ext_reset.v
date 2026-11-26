module ip_pad_convert_to_xrst_wire_in_to_ext_reset (
    input  wire wire_in,
    output wire ext_reset
);

    assign ext_reset = wire_in;

endmodule
