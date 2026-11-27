#!/bin/bash
export MAIN_APP=AWorldMagic
export PATH=${HOME}/bin/local/verilator/5.052/bin/:$PATH

. "$(dirname "${BASH_SOURCE[0]}")/common.sh"
# link_ip_lib
# link_file
# link_toolchain

prepare_log_path "${AWM_MAKE_TB_LOG_PATH}" "${AWM_MAKE_TB_LOG_PATH_FILE}"

cd ${REPO_SIM}/sim

script -q -f -c "make tb" "${AWM_MAKE_TB_LOG_PATH_FILE}" > /dev/null
