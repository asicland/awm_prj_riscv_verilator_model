`ifdef VERILATOR
  function [7:0] getbufferReq;
    /* verilator public */
    begin
      getbufferReq = (ahb_m1_ahb3lite_00_HWDATA);
    end
  endfunction

  function printfbufferReq;
    /* verilator public */
    begin
      printfbufferReq = ((ahb_m1_ahb3lite_00_HADDR == 32'h1C00_0000) && ahb_m1_ahb3lite_00_HWRITE);
    end
  endfunction

  function void writeRstAddr;
    /* verilator public */
    input [31:0] boot_addr;
    begin
      rst_ctrl.rst_addr = boot_addr;
    end
  endfunction

  // gen_generic is the GENERIC generate label in rl_ram_1r1w
  function void writeWordIRAM;
    /* verilator public */
    input [31:0] addr_val;
    input [31:0] word_val;
    begin
      instr_ram.ram_inst.gen_generic.ram_inst.mem_array[addr_val] = word_val;
    end
  endfunction

  function void writeWordDRAM;
    /* verilator public */
    input [31:0] addr_val;
    input [31:0] word_val;
    begin
      data_ram.ram_inst.gen_generic.ram_inst.mem_array[addr_val] = word_val;
    end
  endfunction
`endif
