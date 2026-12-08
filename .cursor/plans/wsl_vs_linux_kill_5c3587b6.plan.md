---
name: WSL vs Linux kill
overview: AWorldMagic Break 경로에서 WSL kill(Windows host taskkill)과 Local Linux/Remote kill(bash 자손 SIGKILL)을 tool_server.type 기준으로 분리한다.
todos:
  - id: kill-branch
    content: "KillAllChildProcess: WSL/Local_Win은 host taskkill, Local_Linux/Remote는 Wire bash kill로 분기"
    status: completed
  - id: vir-comment
    content: KillCmdTreeIfRunning에 Break 경로와 역할 구분 주석만 추가
    status: completed
  - id: verify-break
    content: WSL Break All과 Local Linux/Remote Break 회귀 확인 포인트 정리
    status: completed
isProject: false
---

# WSL kill과 Local Linux kill 분리

- **Created**: 2026-12-08 11:45
- **Last Modified**: 2026-12-08 11:45

## Summary

Simulation Break All이 WSL과 Local Linux에서 같은 Linux `pgrep`/`kill` 명령을 쓰고 있어 WSL에서는 죽지 않는다. `tool_server.type`으로 kill 방식을 나눈다.

**구현 저장소**: `C:\AsicLand\gitlab\al_sw_tools\AWorldMagic` (이 워크스페이스 밖 — 실행 시 해당 경로 쓰기 허락 필요)

## 문제

```mermaid
flowchart TD
  breakAll[MassMgr_BreakAll] --> makeBreak[Make_Base_Break]
  makeBreak --> killCli[KillAllChildProcess]
  killCli --> virSock[VirSocket_WSL]
  virSock --> bad["wsl.exe bash: pgrep/kill LastPid"]
  bad --> fail[Windows_PID_in_Linux_namespace]
```

- WSL 실행: `wsl.exe -e /bin/bash -c <cmd>` → `LastPid` = **Windows** `wsl.exe` PID ([VirCommand.cpp](C:/AsicLand/gitlab/al_sw_tools/AWorldMagic/src_mvvm/AL_Behavior/Client/AwmSocket/VirCommand.cpp) `AppendPid(process->processId())`)
- Break kill: 동일 `LastPid`로 Linux `pgrep`/`kill` 스크립트를 다시 **WSL bash**로 실행 ([KillAllChildProcess.cpp](C:/AsicLand/gitlab/al_sw_tools/AWorldMagic/src_mvvm/AL_Behavior/Client/KillAllChildProcess.cpp) `KillCommandForParentPid`)
- Local Linux: `LastPid`가 Linux PID이고 `/bin/sh`로 kill → 맞음
- 소켓 정리용 `KillCmdTreeIfRunning`은 Windows 호스트에서 이미 `taskkill /F /T`를 쓰지만, Break All 본경로는 이를 타지 않음

## 결정 (고정)

| `tool_server.type` | `LastPid` 의미 | Break kill |
|---|---|---|
| `WSL` | Windows `wsl.exe` PID | **호스트**에서 `taskkill /F /T /PID <LastPid>` (Wire/VirSocket CMD로 보내지 않음) |
| `Local_Linux` | Linux shell PID | 기존 bash 자손 walk + `kill -9` (VirSocket CMD) |
| `Remote` | 원격 Linux PID | 기존과 동일 (RealSocket + bash kill / 합성 `pkill -f` 유지) |
| `Local_Win` | Windows `cmd.exe` PID | 호스트 `taskkill /F /T` (WSL과 동일 호스트 경로; bash kill 금지) |

합성(`dc_main.tcl` `pkill -f`) 분기는 Remote/Linux 전용으로 유지한다. WSL 시뮬 Break만 이번 범위의 핵심이다.

## 목표 흐름

```mermaid
flowchart TD
  breakAll[MassMgr_BreakAll] --> makeBreak[Make_Base_Break]
  makeBreak --> killCli[KillAllChildProcess]
  killCli --> typeCheck{ToolServer_GetType}
  typeCheck -->|WSL_or_Local_Win| hostKill["QProcess taskkill /F /T /PID"]
  typeCheck -->|Local_Linux_or_Remote| wireKill["Wire CMD: bash pgrep/kill tree"]
```

## 변경 파일

1. [KillAllChildProcess.cpp](C:/AsicLand/gitlab/al_sw_tools/AWorldMagic/src_mvvm/AL_Behavior/Client/KillAllChildProcess.cpp) / [.h](C:/AsicLand/gitlab/al_sw_tools/AWorldMagic/src_mvvm/AL_Behavior/Client/KillAllChildProcess.h)
   - `KillCommandForParentPid`에 `ToolServer::EType` 반영 (Remote/Local_Linux만 Linux 스크립트 생성)
   - `ServiceOneThread`: `WSL`/`Local_Win`이면 `_Command->Run(wire)` 대신 호스트 `QProcess`로 `taskkill` 실행 후 로그
   - 로그 문구에 type을 넣어 WSL vs Linux local을 구분 (`WSL Break kill: taskkill ...` / 기존 Info 라인)

2. [VirCommand.cpp](C:/AsicLand/gitlab/al_sw_tools/AWorldMagic/src_mvvm/AL_Behavior/Client/AwmSocket/VirCommand.cpp) `KillCmdTreeIfRunning`
   - 동작은 유지 (Windows 호스트 = `taskkill`, Linux 호스트 = bash kill). Break와 역할이 다름을 주석으로만 명시
   - tool type 인자로 바꾸지 않음 — 여기의 PID는 항상 **호스트** `QProcess` PID

3. Factory/호출부 ([Factory_Client.cpp](C:/AsicLand/gitlab/al_sw_tools/AWorldMagic/src_mvvm/AL_Behavior/Factory_Client.cpp), [Make/Base_make.cpp](C:/AsicLand/gitlab/al_sw_tools/AWorldMagic/src_mvvm/AL_Behavior/Client/Make/Base_make.cpp))
   - 시그니처는 이미 `toolServer`를 넘김 → 추가 인자 없이 `LoadedToolServer()->GetType()` 사용

## 비목표

- Linux 쪽 PID를 WSL 안에서 따로 추적/저장하지 않음 (`wsl.exe` 트리 `taskkill`로 자손 bash/make/sim 종료)
- Remote 합성 `pkill -f dc_main.tcl` 경로 변경 없음
- RVM(`rvm_awm/simulation/*.sh`) 스크립트 변경 없음

## 검증

- Windows + `tool_server.type=wsl`: Regression 실행 중 Break All → 로그에 `taskkill`, `wsl.exe`/내부 bash·`make run`·시뮬 프로세스 종료
- Linux + `Local_Linux`(또는 Linux 네이티브): Break All → 기존 bash 자손 kill 로그, 동작 유지
- Remote 합성 Break: 기존 `pkill -f` 경로 회귀 없음
