# if_reset_hw / if_reset_sw / if_reset_en 전환 및 TB 생성 검증

- **Created**: 2026-12-23 15:53
- **Last Modified**: 2026-12-23 16:08

## Summary

[rvm_awm/library/asicland/if_hw_reset](rvm_awm/library/asicland/if_hw_reset)와 [rvm_awm/library/asicland/if_reset](rvm_awm/library/asicland/if_reset)를 삭제하고, AWorldMagic User Manual의 [if_reset_hw/overview.html](C:\Asicland\github\AWorldMagicDev\doc\www\user-manual\aworldmagic\asicland-bus-model\if_reset_hw\overview.html) 규격대로 세 가지 리셋 버스 라이브러리를 생성한다. 외부 리셋용 [rvm_awm/library/asicland/if_xrst](rvm_awm/library/asicland/if_xrst)는 그대로 유지한다. 이어서 `rvm_awm/library/`와 `rvm_awm/designs/`의 모든 리셋 인터페이스를 새 VLNV로 이전하고 `awm.exe`로 테스트벤치 생성을 검증한다.

- `if_reset_hw` (`busDef asicland:if_reset_hw:reset:1.0`): FlipFlop 등 HW 장치에 의한 리셋
- `if_reset_sw` (`busDef asicland:if_reset_sw:reset:1.0`): Software 레지스터 제어에 의한 리셋
- `if_reset_en` (`busDef asicland:if_reset_en:reset:1.0`): enable 신호가 Low->High로 천이할 때 해당 `reset_hw`를 트리거하는 용도

## 1. 기존 리셋 라이브러리 삭제 및 `if_xrst` 유지

- 삭제: [rvm_awm/library/asicland/if_hw_reset](rvm_awm/library/asicland/if_hw_reset) (17개 XML)
- 삭제: [rvm_awm/library/asicland/if_reset](rvm_awm/library/asicland/if_reset) (26개 XML)
- 유지: [rvm_awm/library/asicland/if_xrst](rvm_awm/library/asicland/if_xrst) (`busDef asicland:if_xrst:xrst:1.0`, `absDef asicland:if_xrst:absdef_system:1.0`, `absDef asicland:if_xrst:ext_reset:1.0`)

## 2. `if_reset_hw` / `if_reset_sw` / `if_reset_en` 라이브러리 생성

- 공통 사양: IP-XACT 1685-2014, 폭 `1`, master `out`, slave `in`, `defaultValue` `1'b0`, `kactus2:version` `3,12,11,0`.
- 각 라이브러리당 137개 XML (총 411개):
  - `busDef asicland:{lib}:reset:1.0` (`directConnection=true`, `isAddressable=false`)
  - `absDef asicland:{lib}:absdef_ip:0`, `:1`, `:2` (인스턴스별 21개 `illegal` 포트)
  - `absDef asicland:{lib}:absdef_last:1.0` (`absdef_ip:2` 상속, `can_02_timer_rstn` `illegal` 재기술)
  - 12개 블록 absDef 132개 (`system` 8, `cpu` 20, `sfr` 8, `uart` 12, `gpio` 8, `qspi` 12, `spi_dual` 12, `timer` 8, `dma` 8, `sram` 8, `wdt` 12, `can` 16)

## 3. 프로젝트 absDef 생성 및 `rvm_awm/library` 수정

- `absDef aignacio:riscv_soc:riscv_soc:reset_n` 생성 ([riscv_soc.absDef.reset_n.xml](rvm_awm/library/aignacio/riscv_soc/riscv_soc/reset_n/riscv_soc.absDef.reset_n.xml))
- `component asicland:ip_xrst:convert_to_reset:ext_reset_to_wire_sw` 출력 인터페이스를 `busDef asicland:if_reset_sw:reset:1.0` / `absDef asicland:if_reset_sw:system:sys_reset0` (`master`)로 이전
- `rvm_awm/library/aignacio/ip` leaf IP 17개(18개 리셋 인터페이스)를 `busDef asicland:if_reset_hw:reset:1.0` 단일 리셋 absDef로 이전하고 기존 `ahb_bus_hresetn_sw` tie-off 제거

## 4. `rvm_awm/designs` 수정

- `component aignacio:platform:ri5cy_ahb_wrapper:1.0`: `rst` -> `asicland:if_reset_hw:cpu:cm3_sysresetn0`
- `component aignacio:chip:riscv_soc:1.0`: `reset_n` -> `aignacio:riscv_soc:riscv_soc:reset_n`
- `design aignacio:chip:riscv_soc.design:1.0`: `interconnection reset_n` 유지 및 description 갱신
- `component aignacio:system:artix_wrapper:1.0`: `reset_n` -> `aignacio:riscv_soc:riscv_soc:reset_n`

## 5. 검증

- 잔여 참조(`if_hw_reset`, 옛 `if_reset`) 0건 확인 및 XML well-formed 검사
- `awm.exe sim tb build -vlnv=aignacio:system:artix_wrapper:1.0 -view=hierarchy -generate_verilog=true` 에러 없음 확인 및 생성 Verilog 리셋 배선 점검
