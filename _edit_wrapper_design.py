# One-shot design edit. Deleted after it runs.
import re
from pathlib import Path

path = Path(r"y:\dev2\github\awm_prj_riscv_verilator_model\rvm_awm\designs\aignacio\platform\ri5cy_ahb_wrapper\1.0\ri5cy_ahb_wrapper.design.1.0.xml")
raw = path.read_bytes()
nl = "\r\n" if b"\r\n" in raw else "\n"
text = raw.decode("utf-8").replace("\r\n", "\n")

drop_adhoc = [
    "instr_hwdata_o", "instr_hwrite_o", "instr_hsize_o", "instr_hburst_o",
    "instr_hprot_o", "instr_htrans_o", "instr_hmastlock_o", "instr_hready_o",
    "instr_hrdata_i", "instr_hreadyout_i", "instr_hresp_i",
    "data_hwdata_o", "data_hwrite_o", "data_hsize_o", "data_hburst_o",
    "data_hprot_o", "data_htrans_o", "data_hmastlock_o", "data_hready_o",
    "data_hrdata_i", "data_hreadyout_i", "data_hresp_i",
    "apu_master_req_o", "apu_master_ready_o", "apu_master_gnt_i",
    "apu_master_operands_o", "apu_master_op_o", "apu_master_flags_o",
    "apu_master_valid_i", "apu_master_result_i", "apu_master_flags_i",
]
for name in drop_adhoc:
    pat = re.compile(
        r"\t\t<ipxact:adHocConnection>\n"
        rf"\t\t\t<ipxact:name>{re.escape(name)}</ipxact:name>\n"
        r".*?"
        r"\t\t</ipxact:adHocConnection>\n",
        re.S,
    )
    text, n = pat.subn("", text, count=1)
    if n != 1:
        raise SystemExit(f"adhoc {name} removed {n}")

for port in ("instr_haddr_o", "data_haddr_o"):
    line = f"\t\t\t\t<ipxact:externalPortReference portRef=\"{port}\"/>\n"
    if text.count(line) != 1:
        raise SystemExit(f"external {port} count {text.count(line)}")
    text = text.replace(line, "", 1)

insert = (
    "\t\t<ipxact:interconnection>\n"
    "\t\t\t<ipxact:name>ahb_instr_bus</ipxact:name>\n"
    "\t\t\t<ipxact:activeInterface componentRef=\"instr_ahb\" busRef=\"ahb\"/>\n"
    "\t\t\t<ipxact:hierInterface busRef=\"ahb_instr\"/>\n"
    "\t\t</ipxact:interconnection>\n"
    "\t\t<ipxact:interconnection>\n"
    "\t\t\t<ipxact:name>ahb_data_bus</ipxact:name>\n"
    "\t\t\t<ipxact:activeInterface componentRef=\"data_ahb\" busRef=\"ahb\"/>\n"
    "\t\t\t<ipxact:hierInterface busRef=\"ahb_data\"/>\n"
    "\t\t</ipxact:interconnection>\n"
    "\t\t<ipxact:interconnection>\n"
    "\t\t\t<ipxact:name>apu</ipxact:name>\n"
    "\t\t\t<ipxact:activeInterface componentRef=\"riscv_core_i\" busRef=\"apu\"/>\n"
    "\t\t\t<ipxact:hierInterface busRef=\"apu\"/>\n"
    "\t\t</ipxact:interconnection>\n"
)
marker = "\t</ipxact:interconnections>\n"
if text.count(marker) != 1:
    raise SystemExit("interconnections close count")
text = text.replace(marker, insert + marker, 1)

drop_routes = drop_adhoc[:]
for name in drop_routes:
    pat = re.compile(
        rf"\t\t\t<kactus2:route kactus2:connRef=\"{re.escape(name)}\" kactus2:offPage=\"true\">\n"
        r".*?"
        r"\t\t\t</kactus2:route>\n",
        re.S,
    )
    text, n = pat.subn("", text, count=1)
    if n != 1:
        raise SystemExit(f"route {name} removed {n}")

route_insert = (
    "\t\t\t<kactus2:route kactus2:connRef=\"ahb_instr_bus\" kactus2:offPage=\"true\">\n"
    "\t\t\t</kactus2:route>\n"
    "\t\t\t<kactus2:route kactus2:connRef=\"ahb_data_bus\" kactus2:offPage=\"true\">\n"
    "\t\t\t</kactus2:route>\n"
    "\t\t\t<kactus2:route kactus2:connRef=\"apu\" kactus2:offPage=\"true\">\n"
    "\t\t\t</kactus2:route>\n"
)
anchor = "\t\t\t<kactus2:route kactus2:connRef=\"data_mem\" kactus2:offPage=\"true\">"
idx = text.find(anchor)
if idx < 0:
    raise SystemExit("data_mem route missing")
end = text.find("\t\t\t</kactus2:route>\n", idx)
if end < 0:
    raise SystemExit("data_mem route end missing")
end += len("\t\t\t</kactus2:route>\n")
text = text[:end] + route_insert + text[end:]

hide_ports = set(drop_adhoc) | {
    "hburst_o", "hmastlock_o", "hprot_o", "hrdata_i", "hready_o",
    "hreadyout_i", "hresp_i", "hsize_o", "htrans_o", "hwdata_o", "hwrite_o",
    "instr_haddr_o", "data_haddr_o",
}
text, nvis = re.subn(
    r"^[ \t]*<kactus2:adHocVisible portName=\"([^\"]+)\"[^>]*/>\n",
    lambda m: "" if m.group(1) in hide_ports else m.group(0),
    text,
    flags=re.M,
)
print("visibility lines considered", nvis)

gfx = (
    "\t\t<kactus2:interfaceGraphics>\n"
    "\t\t\t<kactus2:name>apu</kactus2:name>\n"
    "\t\t\t<kactus2:position x=\"60\" y=\"1950\"/>\n"
    "\t\t\t<kactus2:direction x=\"1\" y=\"0\"/>\n"
    "\t\t</kactus2:interfaceGraphics>\n"
)
gfx_anchor = "\t</ipxact:vendorExtensions>\n</ipxact:design>\n"
if not text.endswith(gfx_anchor) and gfx_anchor not in text:
    raise SystemExit("graphics anchor missing")
text = text.replace(
    "\t\t</kactus2:interfaceGraphics>\n\t</ipxact:vendorExtensions>\n",
    "\t\t</kactus2:interfaceGraphics>\n" + gfx + "\t</ipxact:vendorExtensions>\n",
    1,
)

old_desc = "HSEL is ad-hoc through filter_oor, so AHB is not an interconnection. Instruction we, be, and wdata are tied. error_o and ext_perf_counters_i are open. apu_master_type_o is omitted because WAPUTYPE is 0. Active-low core_rstn."
new_desc = "ahb_instr_bus and ahb_data_bus connect ri5cy_to_ahb.ahb to hier ahb_instr and ahb_data. HSEL stays ad-hoc through filter_oor. HADDR is also tapped ad-hoc to filter addr_i. apu connects riscv_core_i.apu to hier apu. Instruction we, be, and wdata are tied. error_o and ext_perf_counters_i are open. apu_master_type_o is omitted because WAPUTYPE is 0. Active-low core_rstn."
if old_desc not in text:
    raise SystemExit("description missing")
text = text.replace(old_desc, new_desc, 1)

out = text.replace("\n", nl)
path.write_bytes(out.encode("utf-8"))
print("design updated", len(out))
