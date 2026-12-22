#! /usr/bin/env python3
import sys
import os
import argparse
from pathlib import Path


def sysCmd(cmd):
    sysCmd = str(cmd)
    os.system(sysCmd)


def parse_arguments():
    parser = argparse.ArgumentParser(description='Testbench Compilation Script')
    parser.add_argument('-d', '--define', nargs='+',
                        help='Options for specifying the user specific define')
    return parser.parse_args()


def compile_command_execution(cmd, work_dir):
    current_path = os.getcwd()
    os.chdir(work_dir)
    sysCmd(cmd)
    os.chdir(current_path)


def main():
    print('\033[30;43;1m################################################# Simulation Start #################################################\033[0m \n')
    print('\033[30;47;1m################################################# Create Directory #################################################\033[0m ')

    tb_compile_args = parse_arguments()

    if os.environ.get('MAIN_APP') == 'AWorldMagic':
        work_dir = os.environ.get('AWM_MAKE_TB_PATH', '')
        if not work_dir:
            raise EnvironmentError('MAIN_APP=AWorldMagic requires AWM_TB_PATH')
        if not os.path.exists(work_dir):
            os.makedirs(work_dir)
    else:
        print('ERROR: MAIN_APP is not set\n')
        sys.exit(1)

    os.chdir(work_dir)

    design_root = Path(__file__).resolve().parents[2] / 'rvm_design'
    cpp_dir = design_root / 'tb' / 'cpp'
    cpp_sources = ' '.join(str(path) for path in sorted(cpp_dir.glob('*.cpp')))
    top_module = 'riscv_soc'
    out_dir = 'output_verilator'
    threads = os.cpu_count() or 1
    cflags = (
        f'-I{cpp_dir / "elfio"} -O3 -g3 -Wall -Werror -Wno-aligned-new '
        f'-DWAVEFORM_VCD=\\"/tmp/{top_module}.vcd\\" '
        '-DIRAM_KB_SIZE=\\"32\\" '
        '-DDRAM_KB_SIZE=\\"32\\" '
        '-DJTAG_BOOT=\\"0\\" '
        '-DJTAG_PORT=\\"8080\\" '
        '-DEN_VCD=\\"0\\"'
    )
    tb_user_define = ""
    if tb_compile_args.define:
        for define in tb_compile_args.define:
            tb_user_define += f'+define+{define} '

    tb_common_cmd = (
        'verilator '
        f'-CFLAGS "{cflags}" '
        f'--top-module {top_module} '
        f'--Mdir {out_dir} '
        '-O3 '
        '-Wno-CASEINCOMPLETE '
        '-Wno-WIDTH '
        '-Wno-COMBDLY '
        '-Wno-UNOPTFLAT '
        '-Wno-LITENDIAN '
        '-Wno-UNSIGNED '
        '-Wno-IMPLICIT '
        '-Wno-CASEWITHX '
        '-Wno-CASEX '
        '-Wno-BLKANDNBLK '
        '-Wno-CMPCONST '
        '-Wno-MODDUP '
        '-Wno-TIMESCALEMOD '
        '-Wno-UNOPTTHREADS '
        '--timescale 10ns/100ps '
        '--exe '
        f'--threads {threads} '
        '--trace '
        '--trace-depth 10000 '
        '--trace-max-array 10000 '
        '--trace-max-width 10000 '
        '--cc '
        f'-I{cpp_dir} '
        '+define+IRAM_KB_SIZE=32 '
        '+define+DRAM_KB_SIZE=32 '
        '+define+JTAG_BOOT=0 '
        '+define+SIMULATION '
        f'{tb_user_define}'
        '-f sim_list.f '
        f'{cpp_sources} '
        f'-o {top_module} '
        f'&& make -C {out_dir} -f V{top_module}.mk'
    )

    compile_command_execution(tb_common_cmd, work_dir)


if __name__ == '__main__':
    ENV = os.environ
    ENV['PYTHONDONTWRITEBYTECODE'] = '1'

    main()
