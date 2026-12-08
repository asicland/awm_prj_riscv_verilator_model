#!/bin/bash
# Local bash harness for regression.sh (AWorldMagic-like env).
# Usage (WSL/Linux):
#   cd rvm_awm/simulation
#   bash ./test_regression.sh
#   bash ./test_regression.sh hello_world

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
export AWM_TEST_BENCH=awm_tb_artix_wrapper_latest
export AWM_TEST_CASE="${1:-hello_world}"
export AWM_PRJ_VLNV_VENDOR=aignacio

export AWM_DATE_MMDD="$(date +%m%d)"
export AWM_TIME_HHmm="$(date +%H%M)"
export AWM_TIME_HHmmss="$(date +%H%M%S)"
export AWM_OUTPUT_DIR="${REPO_AWM}/simulation/output"

# Matches rvm_awm/config/awm.sim_cfg.json regression.awm_log_path_file
# (parent dir is what regression.sh passes to prepare_log_path).
export AWM_REGRESSION_LOG_PATH="${REPO_AWM}/simulation/output"
export AWM_REGRESSION_LOG_PATH_FILE="${AWM_REGRESSION_LOG_PATH}/regression_tb_roa_remote.log"

for path in "${REPO_AWM}" "${REPO_SIM}" "${REPO_DESIGN}" "${REPO_TOOL}" "${REPO_SIM}/sim" "${REPO_SIM}/sim/${AWM_TEST_BENCH}"; do
    if [ ! -d "${path}" ]; then
        echo "ERROR: missing directory: ${path}" >&2
        exit 1
    fi
done

if [ ! -f "${SCRIPT_DIR}/regression.sh" ]; then
    echo "ERROR: regression.sh not found: ${SCRIPT_DIR}/regression.sh" >&2
    exit 1
fi

echo "=== test_regression.sh env ==="
echo "HOSTNAME                      : $(uname -n)"
echo "PRJ_ROOT                      : ${PRJ_ROOT}"
echo "REPO_AWM                      : ${REPO_AWM}"
echo "REPO_SIM                      : ${REPO_SIM}"
echo "REPO_DESIGN                   : ${REPO_DESIGN}"
echo "REPO_TOOL                     : ${REPO_TOOL}"
echo "AWM_DESIGN_TOP                : ${AWM_DESIGN_TOP}"
echo "AWM_TEST_BENCH                : ${AWM_TEST_BENCH}"
echo "AWM_TEST_CASE                 : ${AWM_TEST_CASE}"
echo "AWM_PRJ_VLNV_VENDOR           : ${AWM_PRJ_VLNV_VENDOR}"
echo "AWM_REGRESSION_LOG_PATH       : ${AWM_REGRESSION_LOG_PATH}"
echo "AWM_REGRESSION_LOG_PATH_FILE  : ${AWM_REGRESSION_LOG_PATH_FILE}"
echo "=============================="

bash "${SCRIPT_DIR}/regression.sh"
exit_code=$?

echo "=== regression.sh finished (exit ${exit_code}) ==="
if [ -f "${AWM_REGRESSION_LOG_PATH_FILE}" ]; then
    echo "log: ${AWM_REGRESSION_LOG_PATH_FILE}"
    tail -n 40 "${AWM_REGRESSION_LOG_PATH_FILE}" || true
else
    echo "WARNING: log file not found: ${AWM_REGRESSION_LOG_PATH_FILE}" >&2
fi

exit "${exit_code}"
