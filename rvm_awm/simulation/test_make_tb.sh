#!/bin/bash
# Local bash harness for make_tb.sh (AWorldMagic-like env).
# Usage (WSL/Linux):
#   cd rvm_awm/simulation
#   bash ./test_make_tb.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AWM_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
PRJ_ROOT="$(cd "${AWM_ROOT}/.." && pwd)"

export MAIN_APP=AWorldMagic

export REPO_AWM="${PRJ_ROOT}/rvm_awm"
export REPO_SIM="${PRJ_ROOT}/rvm_sim"
export REPO_DESIGN="${PRJ_ROOT}/rvm_design"
export REPO_TOOL="${PRJ_ROOT}/rvm_tool"

export AWM_DESIGN_TOP=artix_wrapper
export AWM_TEST_BENCH="${AWM_DESIGN_TOP}"
export AWM_PRJ_VLNV_VENDOR=aignacio

export AWM_DATE_MMDD="$(date +%m%d)"
export AWM_TIME_HHmm="$(date +%H%M)"
export AWM_TIME_HHmmss="$(date +%H%M%S)"
export AWM_OUTPUT_DIR="${REPO_AWM}/simulation/output"

# Matches rvm_awm/config/awm.sim_cfg.json test_bench.awm_log_path_file
# (parent dir is what make_tb.sh passes to prepare_log_path).
export AWM_MAKE_TB_LOG_PATH="${REPO_AWM}/simulation/output"
export AWM_MAKE_TB_LOG_PATH_FILE="${AWM_MAKE_TB_LOG_PATH}/maketb_tb_roa_remote.log"
export AWM_MAKE_TB_LOG_FILE="${AWM_MAKE_TB_LOG_PATH_FILE}"
export AWM_MAKE_TB_PATH="${REPO_SIM}/sim/awm_tb_${AWM_DESIGN_TOP}_latest"

for path in "${REPO_AWM}" "${REPO_SIM}" "${REPO_DESIGN}" "${REPO_TOOL}" "${REPO_SIM}/sim" "${AWM_MAKE_TB_PATH}"; do
    if [ ! -d "${path}" ]; then
        echo "ERROR: missing directory: ${path}" >&2
        exit 1
    fi
done

if [ ! -f "${AWM_MAKE_TB_PATH}/sim_list.f" ]; then
    echo "ERROR: missing file: ${AWM_MAKE_TB_PATH}/sim_list.f" >&2
    exit 1
fi

if [ ! -f "${SCRIPT_DIR}/make_tb.sh" ]; then
    echo "ERROR: make_tb.sh not found: ${SCRIPT_DIR}/make_tb.sh" >&2
    exit 1
fi

echo "=== test_make_tb.sh env ==="
echo "HOSTNAME                      : $(uname -n)"
echo "PRJ_ROOT                      : ${PRJ_ROOT}"
echo "REPO_AWM                      : ${REPO_AWM}"
echo "REPO_SIM                      : ${REPO_SIM}"
echo "REPO_DESIGN                   : ${REPO_DESIGN}"
echo "REPO_TOOL                     : ${REPO_TOOL}"
echo "AWM_DESIGN_TOP                : ${AWM_DESIGN_TOP}"
echo "AWM_TEST_BENCH                : ${AWM_TEST_BENCH}"
echo "AWM_PRJ_VLNV_VENDOR           : ${AWM_PRJ_VLNV_VENDOR}"
echo "AWM_MAKE_TB_PATH              : ${AWM_MAKE_TB_PATH}"
echo "AWM_MAKE_TB_LOG_PATH          : ${AWM_MAKE_TB_LOG_PATH}"
echo "AWM_MAKE_TB_LOG_PATH_FILE     : ${AWM_MAKE_TB_LOG_PATH_FILE}"
echo "AWM_MAKE_TB_LOG_FILE          : ${AWM_MAKE_TB_LOG_FILE}"
echo "=============================="

bash "${SCRIPT_DIR}/make_tb.sh"
exit_code=$?

echo "=== make_tb.sh finished (exit ${exit_code}) ==="
if [ -f "${AWM_MAKE_TB_LOG_PATH_FILE}" ]; then
    echo "log: ${AWM_MAKE_TB_LOG_PATH_FILE}"
    tail -n 40 "${AWM_MAKE_TB_LOG_PATH_FILE}" || true
else
    echo "WARNING: log file not found: ${AWM_MAKE_TB_LOG_PATH_FILE}" >&2
fi

#exit "${exit_code}"
