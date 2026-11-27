#!/bin/bash

is_soc_awm() {
    if [ "${HOST}" = "soc_awm" ]; then
        echo "True"
    else
        echo "False"
    fi
}

link_ip_lib() {
    local IP_LIB_DST=${REPO_DESIGN}/IP_LIB
    local io_src mem_src std_src
    local name src dst cur

    if [ "$(is_soc_awm)" = "True" ]; then
        io_src=/home/awmroot/TSMC_DK/N130/CL013G/IO
        mem_src=/home/awmroot/AL_DK/ROA/roa_git/roa/dk/MEM
        std_src=/home/awmroot/TSMC_DK/N130/CL013G/STD
    else
        io_src=/home/TSMC_DK/N130/CL013G/IO
        mem_src=/home/shhong/PROJECT/ROA/roa_git/roa/dk/MEM
        std_src=/home/TSMC_DK/N130/CL013G/STD
    fi

    if [ -L "${IP_LIB_DST}" ]; then
        rm -f "${IP_LIB_DST}"
    fi
    mkdir -p "${IP_LIB_DST}"

    for name in IO MEM STD; do
        case "${name}" in
            IO) src="${io_src}" ;;
            MEM) src="${mem_src}" ;;
            STD) src="${std_src}" ;;
        esac
        dst="${IP_LIB_DST}/${name}"
        if [ -L "${dst}" ]; then
            cur="$(readlink "${dst}")"
            cur="${cur%/}"
            if [ "${cur}" = "${src}" ]; then
                continue
            fi
            rm -f "${dst}"
        elif [ -e "${dst}" ]; then
            rm -rf "${dst}"
        fi
        ln -s "${src}/" "${dst}"
    done
}

link_file() {
    local dst src cur
    local spec

    mkdir -p "${REPO_SIM}/regress" "${REPO_SIM}/sim"

    for spec in \
        "${REPO_SIM}/regress/cpu_test_case.xml|../sim/test_case.xml" \
        "${REPO_SIM}/sim/project_roa.json|../regress/project_roa.json"
    do
        dst="${spec%%|*}"
        src="${spec#*|}"
        if [ -L "${dst}" ]; then
            cur="$(readlink "${dst}")"
            if [ "${cur}" = "${src}" ]; then
                continue
            fi
            rm -f "${dst}"
        elif [ -e "${dst}" ]; then
            rm -rf "${dst}"
        fi
        ln -s "${src}" "${dst}"
    done
}

link_toolchain() {
    local dst="${REPO_SIM}/source/toolchain"
    local src cur

    if [ "$(is_soc_awm)" = "True" ]; then
        src=/home/awmroot/bin/AWorldMagic/AMagic/core/project/ROA_250611/roa_sim/source/toolchain
    else
        src=/soc_home/soc_data2/AWorldMagic/toolchain/roa/toolchain
    fi

    mkdir -p "${REPO_SIM}/source"

    if [ -L "${dst}" ]; then
        cur="$(readlink "${dst}")"
        if [ "${cur}" = "${src}" ]; then
            return
        fi
        rm -f "${dst}"
    elif [ -e "${dst}" ]; then
        rm -rf "${dst}"
    fi
    ln -s "${src}" "${dst}"
}

prepare_log_path() {
    local log_path="$1"
    local log_path_file="$2"
    local i=0

    rm -rf "${log_path}"
    mkdir -p "${log_path}"
    mkdir -p "${log_path}"
    [ -f "${log_path_file}" ] && rm "${log_path_file}"
    touch "${log_path_file}"
    while [ ! -f "${log_path_file}" ] && [ "${i}" -lt 30 ]
    do
        sleep 0.1
        i=$((i+1))
    done
}
