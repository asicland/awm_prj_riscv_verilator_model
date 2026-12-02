# `aignacio:if_apu:apu_master:1.0`

RI5CY `apu_master_*` 포트다. 출처는 [riscv_core.md](../../component/riscv_core.md)와 `rvm_design/ips/riscv/rtl/riscv_core.sv`의 `apu-interconnect`다. AMBA나 `asicland:if_*`를 재사용하지 않는다. `fregfile_disable_i`는 이 버스가 아니다.

| 필드 | 값 |
|---|---|
| vendor | `aignacio` |
| library | `if_apu` |
| name | `apu_master` |
| version | `1.0` |

busDef 파일은 `rvm_awm/library/aignacio/if_apu/apu_master/1.0/apu_master.1.0.xml`이다.

| 항목 | 값 |
|---|---|
| `directConnection` | `true` |
| `isAddressable` | `false` |

방향이 있는 logical 포트는 absDef `aignacio:if_apu:apu_master_absdef:1.0`에 둔다. `busType`은 위 busDef다. 파일은 `rvm_awm/library/aignacio/if_apu/apu_master_absdef/1.0/apu_master_absdef.absDef.1.0.xml`이다. `ipxact:name`은 `apu_master_absdef`다.

코어가 master다. 아래 방향은 `onMaster`다. `onSlave`는 그 반대다. presence는 `onMaster`와 `onSlave` 모두 `illegal`이다. 폭은 `riscv_core` 파라미터다. `WAPUTYPE`가 0이면 `apu_master_type_o` 폭은 0이다. 그 logical은 absDef와 portMap에서 빼지 않는다.

## logical 포트

이 표는 `aignacio:if_apu:apu_master_absdef:1.0`이다. 이름은 [ri5cy_ahb_wrapper.md](../../../design/platform/ri5cy_ahb_wrapper.md)의 `apu_master_*`와 같다. presence는 전부 `illegal`이다.

| logical | 폭 | master 방향 | slave 방향 | presence |
|---|---|---|---|---|
| `apu_master_req_o` | 1 | out | in | `illegal` |
| `apu_master_ready_o` | 1 | out | in | `illegal` |
| `apu_master_gnt_i` | 1 | in | out | `illegal` |
| `apu_master_operands_o` | `APU_NARGS_CPU` × 32 | out | in | `illegal` |
| `apu_master_op_o` | `APU_WOP_CPU` | out | in | `illegal` |
| `apu_master_type_o` | `WAPUTYPE` | out | in | `illegal` |
| `apu_master_flags_o` | `APU_NDSFLAGS_CPU` | out | in | `illegal` |
| `apu_master_valid_i` | 1 | in | out | `illegal` |
| `apu_master_result_i` | 32 | in | out | `illegal` |
| `apu_master_flags_i` | `APU_NUSFLAGS_CPU` | in | out | `illegal` |

## extend

component는 `aignacio:if_apu:apu_master_absdef:1.0`을 직접 쓰지 않는다. 아래 absDef가 그 absDef를 extend한다. `busType`은 `aignacio:if_apu:apu_master:1.0`이다. name은 `apu_master_rtl`이고 version이 다르다. `ipxact:name`은 `apu_master_rtl`이다. 부모에 없는 logical을 추가하지 않는다.

`aignacio:if_apu:apu_master_rtl:all`은 부모의 모든 logical을 `required`로 바꾼다.

logical 하나짜리 absDef는 그 logical만 `required`다. 나머지 logical은 상속된 `illegal`이다. version은 그 logical 이름이다.

| absDef | extend | `required` |
|---|---|---|
| `aignacio:if_apu:apu_master_rtl:all` | `apu_master_absdef` | 모든 logical |
| `aignacio:if_apu:apu_master_rtl:apu_master_req_o` | `apu_master_absdef` | `apu_master_req_o` |
| `aignacio:if_apu:apu_master_rtl:apu_master_ready_o` | `apu_master_absdef` | `apu_master_ready_o` |
| `aignacio:if_apu:apu_master_rtl:apu_master_gnt_i` | `apu_master_absdef` | `apu_master_gnt_i` |
| `aignacio:if_apu:apu_master_rtl:apu_master_operands_o` | `apu_master_absdef` | `apu_master_operands_o` |
| `aignacio:if_apu:apu_master_rtl:apu_master_op_o` | `apu_master_absdef` | `apu_master_op_o` |
| `aignacio:if_apu:apu_master_rtl:apu_master_type_o` | `apu_master_absdef` | `apu_master_type_o` |
| `aignacio:if_apu:apu_master_rtl:apu_master_flags_o` | `apu_master_absdef` | `apu_master_flags_o` |
| `aignacio:if_apu:apu_master_rtl:apu_master_valid_i` | `apu_master_absdef` | `apu_master_valid_i` |
| `aignacio:if_apu:apu_master_rtl:apu_master_result_i` | `apu_master_absdef` | `apu_master_result_i` |
| `aignacio:if_apu:apu_master_rtl:apu_master_flags_i` | `apu_master_absdef` | `apu_master_flags_i` |

파일은 각 absDef의 VLNV 폴더다. `{name}.absDef.{version}.xml`이다.

| absDef | 파일 |
|---|---|
| `aignacio:if_apu:apu_master_rtl:all` | `rvm_awm/library/aignacio/if_apu/apu_master_rtl/all/apu_master_rtl.absDef.all.xml` |
| `aignacio:if_apu:apu_master_rtl:apu_master_req_o` | `rvm_awm/library/aignacio/if_apu/apu_master_rtl/apu_master_req_o/apu_master_rtl.absDef.apu_master_req_o.xml` |
| `aignacio:if_apu:apu_master_rtl:apu_master_ready_o` | `rvm_awm/library/aignacio/if_apu/apu_master_rtl/apu_master_ready_o/apu_master_rtl.absDef.apu_master_ready_o.xml` |
| `aignacio:if_apu:apu_master_rtl:apu_master_gnt_i` | `rvm_awm/library/aignacio/if_apu/apu_master_rtl/apu_master_gnt_i/apu_master_rtl.absDef.apu_master_gnt_i.xml` |
| `aignacio:if_apu:apu_master_rtl:apu_master_operands_o` | `rvm_awm/library/aignacio/if_apu/apu_master_rtl/apu_master_operands_o/apu_master_rtl.absDef.apu_master_operands_o.xml` |
| `aignacio:if_apu:apu_master_rtl:apu_master_op_o` | `rvm_awm/library/aignacio/if_apu/apu_master_rtl/apu_master_op_o/apu_master_rtl.absDef.apu_master_op_o.xml` |
| `aignacio:if_apu:apu_master_rtl:apu_master_type_o` | `rvm_awm/library/aignacio/if_apu/apu_master_rtl/apu_master_type_o/apu_master_rtl.absDef.apu_master_type_o.xml` |
| `aignacio:if_apu:apu_master_rtl:apu_master_flags_o` | `rvm_awm/library/aignacio/if_apu/apu_master_rtl/apu_master_flags_o/apu_master_rtl.absDef.apu_master_flags_o.xml` |
| `aignacio:if_apu:apu_master_rtl:apu_master_valid_i` | `rvm_awm/library/aignacio/if_apu/apu_master_rtl/apu_master_valid_i/apu_master_rtl.absDef.apu_master_valid_i.xml` |
| `aignacio:if_apu:apu_master_rtl:apu_master_result_i` | `rvm_awm/library/aignacio/if_apu/apu_master_rtl/apu_master_result_i/apu_master_rtl.absDef.apu_master_result_i.xml` |
| `aignacio:if_apu:apu_master_rtl:apu_master_flags_i` | `rvm_awm/library/aignacio/if_apu/apu_master_rtl/apu_master_flags_i/apu_master_rtl.absDef.apu_master_flags_i.xml` |
