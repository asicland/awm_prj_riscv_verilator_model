#!/bin/bash

export MAIN_APP=AWorldMagic
export PATH=${HOME}/bin/local/toolchain/xpack-riscv-none-elf-gcc-15.2.0-1/bin:$PATH

export PRJNAME=${AWM_PRJ_VLNV_VENDOR}
export TEST=${AWM_TEST_CASE}
export TB=${AWM_TEST_BENCH}
export SEL_DIR=${REPO_SIM}/sim/${AWM_TEST_BENCH}

. "$(dirname "${BASH_SOURCE[0]}")/common.sh"
#link_ip_lib
#link_file
#link_toolchain

prepare_log_path "${AWM_REGRESSION_LOG_PATH}" "${AWM_REGRESSION_LOG_PATH_FILE}"

cd ${REPO_SIM}/sim
script -q -f -c "make run" "${AWM_REGRESSION_LOG_PATH_FILE}" > /dev/null

