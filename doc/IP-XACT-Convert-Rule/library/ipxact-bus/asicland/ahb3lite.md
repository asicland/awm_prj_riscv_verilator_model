# `asicland:if_ahb:ahb:1.0`

AWorldMagic User Manual의 Asicland Bus Model `if_ahb`를 따른다. 이 SoC RTL은 AHB3-Lite이므로 **ahb3lite**만 쓴다.

| 필드 | 값 |
|---|---|
| vendor | `asicland` |
| library | `if_ahb` |
| name | `ahb` |
| version | `1.0` |

busDef 파일은 `rvm_awm/library/asicland/if_ahb/ahb/1.0/ahb.1.0.xml`이다.

| 항목 | 값 |
|---|---|
| `directConnection` | `true` |
| `isAddressable` | `true` |

initiator가 master, target이 slave다. 클록과 리셋은 이 버스에 없다.

## 상속

```
absDef asicland:if_ahb:absdef_ip:0
  -> absDef asicland:if_ahb:absdef_ip:1
  -> absDef asicland:if_ahb:absdef_ip:2
  -> absDef asicland:if_ahb:absdef_last:1.0
  -> ahb3lite / ahb5 블록 absDef
```

`absdef_ip:{n}`의 logical presence는 전부 `illegal`이다. `absdef_last:1.0`은 `absdef_ip:2`를 extend하고 validator용 포트 하나를 다시 적는다. 블록 absDef는 `absdef_last:1.0`을 extend한다.

| absDef | 파일 |
|---|---|
| `asicland:if_ahb:absdef_ip:0` | `rvm_awm/library/asicland/if_ahb/absdef_ip/0/absdef_ip.absDef.0.xml` |
| `asicland:if_ahb:absdef_last:1.0` | `rvm_awm/library/asicland/if_ahb/absdef_last/1.0/absdef_last.absDef.1.0.xml` |
| `asicland:if_ahb:ahb3lite:a0` | `rvm_awm/library/asicland/if_ahb/ahb3lite/a0/ahb3lite.absDef.a0.xml` |
| `asicland:if_ahb:ahb3lite:HSEL0` | `rvm_awm/library/asicland/if_ahb/ahb3lite/HSEL0/ahb3lite.absDef.HSEL0.xml` |
| `asicland:if_ahb:ahb3lite:HADDR0` | `rvm_awm/library/asicland/if_ahb/ahb3lite/HADDR0/ahb3lite.absDef.HADDR0.xml` |
| `aignacio:if_ahb:ahb3lite_rtl:intr_ahb` | `rvm_awm/library/aignacio/if_ahb/ahb3lite_rtl/intr_ahb/ahb3lite_rtl.absDef.intr_ahb.xml` |

블록 absDef는 매뉴얼 VLNV 표 전부다. ahb3lite 56개, ahb5 72개.

## ahb3lite logical

이 SoC의 한 busInterface는 인스턴스 `00` 절단을 쓴다.

| logical | 폭 | master 방향 | slave 방향 | `a0` presence |
|---|---|---|---|---|
| `ahb3lite_00_HSEL` | 1 | out | in | `required` |
| `ahb3lite_00_HADDR` | 32 | out | in | `required` |
| `ahb3lite_00_HWDATA` | 32 | out | in | `required` |
| `ahb3lite_00_HRDATA` | 32 | in | out | `required` |
| `ahb3lite_00_HWRITE` | 1 | out | in | `required` |
| `ahb3lite_00_HSIZE` | 3 | out | in | `required` |
| `ahb3lite_00_HBURST` | 3 | out | in | `required` |
| `ahb3lite_00_HPROT` | 4 | out | in | `required` |
| `ahb3lite_00_HTRANS` | 2 | out | in | `required` |
| `ahb3lite_00_HMASTLOCK` | 1 | out | in | `required` |
| `ahb3lite_00_HREADY` | 1 | out | in | `required` |
| `ahb3lite_00_HREADYOUT` | 1 | in | out | `required` |
| `ahb3lite_00_HRESP` | 1 | in | out | `required` |

## 이 SoC portMap

전체 AHB 인터페이스는 `asicland:if_ahb:ahb3lite:a0`다. `ahb_dummy`와 `ahb3lite_sram1rw`에는 `HMASTLOCK` 핀이 없으므로 그 portMap만 생략한다. absDef는 그대로 `a0`다.

| 인터페이스 | absDef |
|---|---|
| interconnect `mst0`–`mst2`, `slv0`–`slv5` | `asicland:if_ahb:ahb3lite:a0` |
| `ahb_to_ri5cy`, `ahb_ri5cy_rom`, bridge `ahb` | `asicland:if_ahb:ahb3lite:a0` |
| wrapper `ahb_instr`, `ahb_data` | `asicland:if_ahb:ahb3lite:a0` |
| `filter_oor.haddr` | `asicland:if_ahb:ahb3lite:HADDR0` |
| `filter_oor.hsel_*`, `ri5cy_to_ahb.hsel` | `asicland:if_ahb:ahb3lite:HSEL0` |
| `ri5cy_to_ahb.ahb` | `aignacio:if_ahb:ahb3lite_rtl:intr_ahb` |

프로젝트 absDef `aignacio:if_ahb:ahb3lite_rtl:intr_ahb`는 `asicland:if_ahb:absdef_last:1.0`을 extend한다. `ahb3lite_00_HSEL`은 illegal이고, 나머지 12신호는 `ahb3lite_00_*` 이름으로 `required`다.
