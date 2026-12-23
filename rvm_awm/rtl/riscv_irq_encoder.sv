module riscv_irq_encoder (
  input  logic [31:0] irq_signals_i,
  output logic        irq_o,
  output logic [4:0]  irq_id_o
);
  assign irq_o = |irq_signals_i;

  always_comb begin
    irq_id_o = 5'd0;
    for (int i = 0; i < 32; i = i + 1) begin
      if (irq_signals_i[i]) begin
        irq_id_o = i[4:0];
      end
    end
  end
endmodule
