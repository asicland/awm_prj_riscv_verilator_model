module ip_xclk_roa_clk_gen_combiner (
    input  wire i_XoCkDig60,
    input  wire i_XoCkRf10,
    output wire o_XoCkDig60,
    output wire o_XoCkRf10
);

    assign o_XoCkDig60 = i_XoCkDig60;
    assign o_XoCkRf10  = i_XoCkRf10;

endmodule
