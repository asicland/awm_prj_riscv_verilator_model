# One-shot generator. Deleted after the XML is written.
from pathlib import Path

ROOT = Path(r"y:\dev2\github\awm_prj_riscv_verilator_model")

NS = (
    '<?xml version="1.0" encoding="UTF-8"?>\n'
    '<ipxact:{kind} xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" '
    'xmlns:ipxact="http://www.accellera.org/XMLSchema/IPXACT/1685-2014" '
    'xmlns:kactus2="http://kactus2.cs.tut.fi" '
    'xsi:schemaLocation="http://www.accellera.org/XMLSchema/IPXACT/1685-2014 '
    'http://www.accellera.org/XMLSchema/IPXACT/1685-2014/index.xsd">\n'
)

AHB = [
    ("HSEL", 1, "out", "in"),
    ("HADDR", 32, "out", "in"),
    ("HWDATA", 32, "out", "in"),
    ("HRDATA", 32, "in", "out"),
    ("HWRITE", 1, "out", "in"),
    ("HSIZE", 3, "out", "in"),
    ("HBURST", 3, "out", "in"),
    ("HPROT", 4, "out", "in"),
    ("HTRANS", 2, "out", "in"),
    ("HMASTLOCK", 1, "out", "in"),
    ("HREADY", 1, "out", "in"),
    ("HREADYOUT", 1, "in", "out"),
    ("HRESP", 1, "in", "out"),
]

APU = [
    ("apu_master_req_o", 1, "out", "in"),
    ("apu_master_ready_o", 1, "out", "in"),
    ("apu_master_gnt_i", 1, "in", "out"),
    ("apu_master_operands_o", 96, "out", "in"),
    ("apu_master_op_o", 6, "out", "in"),
    ("apu_master_type_o", 0, "out", "in"),
    ("apu_master_flags_o", 15, "out", "in"),
    ("apu_master_valid_i", 1, "in", "out"),
    ("apu_master_result_i", 32, "in", "out"),
    ("apu_master_flags_i", 5, "in", "out"),
]


def port_xml(name, width, mdir, sdir, presence, note):
    return (
        "\t\t<ipxact:port>\n"
        f"\t\t\t<ipxact:logicalName>{name}</ipxact:logicalName>\n"
        f"\t\t\t<ipxact:description>{note}</ipxact:description>\n"
        "\t\t\t<ipxact:wire>\n"
        "\t\t\t\t<ipxact:onMaster>\n"
        f"\t\t\t\t\t<ipxact:presence>{presence}</ipxact:presence>\n"
        f"\t\t\t\t\t<ipxact:width>{width}</ipxact:width>\n"
        f"\t\t\t\t\t<ipxact:direction>{mdir}</ipxact:direction>\n"
        "\t\t\t\t</ipxact:onMaster>\n"
        "\t\t\t\t<ipxact:onSlave>\n"
        f"\t\t\t\t\t<ipxact:presence>{presence}</ipxact:presence>\n"
        f"\t\t\t\t\t<ipxact:width>{width}</ipxact:width>\n"
        f"\t\t\t\t\t<ipxact:direction>{sdir}</ipxact:direction>\n"
        "\t\t\t\t</ipxact:onSlave>\n"
        "\t\t\t</ipxact:wire>\n"
        "\t\t</ipxact:port>\n"
    )


def absdef(vendor, library, name, version, bus, ports, presence, description, extends=None):
    body = NS.format(kind="abstractionDefinition")
    body += (
        f"\t<ipxact:vendor>{vendor}</ipxact:vendor>\n"
        f"\t<ipxact:library>{library}</ipxact:library>\n"
        f"\t<ipxact:name>{name}</ipxact:name>\n"
        f"\t<ipxact:version>{version}</ipxact:version>\n"
        f'\t<ipxact:busType vendor="{bus[0]}" library="{bus[1]}" name="{bus[2]}" version="{bus[3]}"/>\n'
    )
    if extends:
        ev, el, en, ever = extends
        body += f'\t<ipxact:extends vendor="{ev}" library="{el}" name="{en}" version="{ever}"/>\n'
    body += "\t<ipxact:ports>\n"
    for item in ports:
        pname, width, mdir, sdir = item
        note = f"{pname}. Width {width}. Presence {presence}."
        body += port_xml(pname, width, mdir, sdir, presence, note)
    body += (
        "\t</ipxact:ports>\n"
        f"\t<ipxact:description>{description}</ipxact:description>\n"
        "\t<ipxact:vendorExtensions>\n"
        "\t\t<kactus2:version>3,12,11,0</kactus2:version>\n"
        "\t</ipxact:vendorExtensions>\n"
        "</ipxact:abstractionDefinition>\n"
    )
    return body


def write(rel, text):
    path = ROOT / rel
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8", newline="\n")
    print("wrote", rel)


AHB_BUS = ("asicland", "if_ahb", "ahb3lite", "1.0")
AHB_EXT = ("asicland", "if_ahb", "ahb3lite_absdef", "1.0")

write(
    "rvm_awm/library/asicland/if_ahb/ahb3lite_absdef/1.0/ahb3lite_absdef.absDef.1.0.xml",
    absdef(
        "asicland", "if_ahb", "ahb3lite_absdef", "1.0", AHB_BUS, AHB, "illegal",
        "AHB3-Lite parent abstraction. All logical presence is illegal. Components extend ahb3lite_rtl.",
    ),
)
write(
    "rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/all/ahb3lite_rtl.absDef.all.xml",
    absdef(
        "asicland", "if_ahb", "ahb3lite_rtl", "all", AHB_BUS, AHB, "required",
        "AHB3-Lite RTL abstraction. Extends ahb3lite_absdef. All logicals are required. Components without HMASTLOCK omit it from portMap.",
        AHB_EXT,
    ),
)
for name, width, mdir, sdir in AHB:
    ver = name.lower()
    write(
        f"rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/{ver}/ahb3lite_rtl.absDef.{ver}.xml",
        absdef(
            "asicland", "if_ahb", "ahb3lite_rtl", ver, AHB_BUS,
            [(name, width, mdir, sdir)], "required",
            f"{name} only. Extends ahb3lite_absdef. This logical is required. Other logicals stay illegal.",
            AHB_EXT,
        ),
    )
intr_ports = [p for p in AHB if p[0] != "HSEL"]
write(
    "rvm_awm/library/aignacio/if_ahb/ahb3lite_rtl/intr_ahb/ahb3lite_rtl.absDef.intr_ahb.xml",
    absdef(
        "aignacio", "if_ahb", "ahb3lite_rtl", "intr_ahb", AHB_BUS, intr_ports, "required",
        "AHB3-Lite without HSEL. Extends asicland:if_ahb:ahb3lite_absdef:1.0. HSEL stays illegal. Other logicals are required.",
        AHB_EXT,
    ),
)

old = ROOT / "rvm_awm/library/asicland/if_ahb/ahb3lite_rtl/1.0/ahb3lite_rtl.absDef.1.0.xml"
if old.exists():
    old.unlink()
    print("deleted", old)
    parent = old.parent
    if parent.exists() and not any(parent.iterdir()):
        parent.rmdir()
        print("removed empty", parent)

APU_BUS = ("aignacio", "if_apu", "apu_master", "1.0")
APU_EXT = ("aignacio", "if_apu", "apu_master_absdef", "1.0")
busdef = NS.format(kind="busDefinition") + (
    "\t<ipxact:vendor>aignacio</ipxact:vendor>\n"
    "\t<ipxact:library>if_apu</ipxact:library>\n"
    "\t<ipxact:name>apu_master</ipxact:name>\n"
    "\t<ipxact:version>1.0</ipxact:version>\n"
    "\t<ipxact:directConnection>true</ipxact:directConnection>\n"
    "\t<ipxact:isAddressable>false</ipxact:isAddressable>\n"
    "\t<ipxact:description>RI5CY apu_master port. The core is master. Not an address bus.</ipxact:description>\n"
    "\t<ipxact:vendorExtensions>\n"
    "\t\t<kactus2:version>3,12,11,0</kactus2:version>\n"
    "\t</ipxact:vendorExtensions>\n"
    "</ipxact:busDefinition>\n"
)
write("rvm_awm/library/aignacio/if_apu/apu_master/1.0/apu_master.1.0.xml", busdef)
write(
    "rvm_awm/library/aignacio/if_apu/apu_master_absdef/1.0/apu_master_absdef.absDef.1.0.xml",
    absdef(
        "aignacio", "if_apu", "apu_master_absdef", "1.0", APU_BUS, APU, "illegal",
        "RI5CY apu_master parent abstraction. All logical presence is illegal. apu_master_type_o width is 0 because WAPUTYPE is 0. Operand width is APU_NARGS_CPU times 32.",
    ),
)
write(
    "rvm_awm/library/aignacio/if_apu/apu_master_rtl/all/apu_master_rtl.absDef.all.xml",
    absdef(
        "aignacio", "if_apu", "apu_master_rtl", "all", APU_BUS, APU, "required",
        "RI5CY apu_master RTL abstraction. Extends apu_master_absdef. All logicals are required. apu_master_type_o has no physical port when WAPUTYPE is 0.",
        APU_EXT,
    ),
)
for name, width, mdir, sdir in APU:
    write(
        f"rvm_awm/library/aignacio/if_apu/apu_master_rtl/{name}/apu_master_rtl.absDef.{name}.xml",
        absdef(
            "aignacio", "if_apu", "apu_master_rtl", name, APU_BUS,
            [(name, width, mdir, sdir)], "required",
            f"{name} only. Extends apu_master_absdef. This logical is required. Other logicals stay illegal.",
            APU_EXT,
        ),
    )

old_ref = 'vendor="asicland" library="if_ahb" name="ahb3lite_rtl" version="1.0"'
new_ref = 'vendor="asicland" library="if_ahb" name="ahb3lite_rtl" version="all"'
targets = [
    "rvm_awm/library/aignacio/ip/ahb_dummy/1.0/ahb_dummy.1.0.xml",
    "rvm_awm/library/aignacio/ip/ahb_ri5cy_rom/1.0/ahb_ri5cy_rom.1.0.xml",
    "rvm_awm/library/aignacio/ip/ahb_to_ri5cy/1.0/ahb_to_ri5cy.1.0.xml",
    "rvm_awm/library/aignacio/ip/ahb3lite_sram1rw/1.0/ahb3lite_sram1rw.1.0.xml",
    "rvm_awm/library/aignacio/ip/ahb3lite_apb_bridge/1.0/ahb3lite_apb_bridge.1.0.xml",
    "rvm_awm/library/aignacio/ip/ahb3lite_interconnect/1.0/ahb3lite_interconnect.1.0.xml",
    "rvm_awm/designs/aignacio/platform/ri5cy_ahb_wrapper/1.0/ri5cy_ahb_wrapper.1.0.xml",
]
for rel in targets:
    path = ROOT / rel
    raw = path.read_bytes()
    nl = "\r\n" if b"\r\n" in raw else "\n"
    text = raw.decode("utf-8")
    count = text.count(old_ref)
    if count == 0:
        raise SystemExit(f"no abstractionRef in {rel}")
    path.write_bytes(text.replace(old_ref, new_ref).replace("\r\n", "\n").replace("\n", nl).encode("utf-8"))
    print(f"retarget {count} in {rel}")
