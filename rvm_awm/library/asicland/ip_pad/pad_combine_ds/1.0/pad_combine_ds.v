module pad_combine_ds (
    input  wire i_ds,
    input  wire i_i,
    output wire i_o,
    input  wire i_oe,
    input  wire i_pue,
    input  wire i_pde,
    output wire o_ds,
    output wire o_i,
    input  wire o_o,
    output wire o_oe,
    output wire o_pue,
    output wire o_pde,
    input  wire signal_ds_value,
    input  wire signal_ds_enable
);

    assign o_i   = i_i;
    assign o_oe  = i_oe;
    assign o_pue = i_pue;
    assign o_pde = i_pde;
    assign i_o   = o_o;
    assign o_ds  = signal_ds_enable ? signal_ds_value : i_ds;

endmodule
