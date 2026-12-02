#!/bin/bash

export MAIN_APP=AWorldMagic
export PATH=${HOME}/bin/local/toolchain/xpack-riscv-none-elf-gcc-15.2.0-1/bin:$PATH

. "$(dirname "${BASH_SOURCE[0]}")/common.sh"
# link_ip_lib
# link_file
# link_toolchain

echo ${AWM_TC_BUILD_LOG_PATH_FILE}
prepare_log_path "${AWM_TC_BUILD_LOG_PATH}" "${AWM_TC_BUILD_LOG_PATH_FILE}"

cd ${REPO_DESIGN}

script -q -f -c "make -C sw/${AWM_TEST_CASE} PREFIX= PREFIX=riscv-none-elf-" "${AWM_TC_BUILD_LOG_PATH_FILE}" > /dev/null
