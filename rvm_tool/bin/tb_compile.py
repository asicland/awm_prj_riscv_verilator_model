#! /usr/bin/env python3
# ---------------------------
# Title
# ---------------------------
# print "<< gsh >>" 

# ---------------------------
# import modules
# ---------------------------
import sys
import os
import re
import textwrap
import argparse
import shutil
import signal
import multiprocessing
import subprocess
import xml.etree.ElementTree as ET
import datetime
from pathlib import Path


# --------------------------
# sys cmd
# --------------------------
def sysCmd ( cmd, disp=0 ):
    sysCmd = str(cmd)
    os.system(sysCmd)
    if(disp>0):
        print (sysCmd + 'DONE..')

def get_directory(dir_path, mode='latest'):
    # 지정된 디렉토리 내의 모든 하위 디렉토리 가져오기
    subdirs = [d for d in Path(dir_path).iterdir() if d.is_dir()] 

    if not subdirs:
        raise ValueError(f"No subdirectories found in {dir_path}")

    # 디렉토리들을 최신 순으로 정렬
    subdirs.sort(key=lambda d: d.stat().st_mtime, reverse=True)

    if mode == 'select':
        # 디렉토리 목록을 표시
        print("Available directories:")
        for idx, subdir in enumerate(subdirs, start=1):
            print(f"{idx}. {subdir.name}")

        # 사용자 입력을 받아 선택된 디렉토리 반환
        while True:
            try:
                choice = int(input("Select version: "))
                if 1 <= choice <= len(subdirs):
                    selected_dir = subdirs[choice - 1]
                    break
                else:
                    print(f"Please select a number between 1 and {len(subdirs)}")
            except ValueError:
                print("Please enter a valid number.")
        return str(selected_dir)
    elif mode == 'latest':
        # 가장 최신의 디렉토리를 자동으로 반환
        latest_subdir = subdirs[0]
        return str(latest_subdir)
    else:
        raise ValueError("Invalid mode. Use 'select' for selection or 'latest' for the latest directory.")

# --------------------------
# Input handler
# --------------------------
class InputHandler:
    def __init__(self):
        self.ENV = os.environ
        self.dut_info = ""

    def get_dut_inputs(self):
        if (tb_top == ''):
            print("\033[31m!!!!!!!!!!CHECK IT!!!!!!!!!!\033[0m")
            print("If you don't insert anything, the default value is \033[32mroa_func\033[0m")
            self.dut_info = input("dut_info: ")
            if self.dut_info == '':
                self.dut_info = 'roa_func'
        else:
            self.dut_info = tb_top

    def get_DUT_info(self):
        return self.dut_info
   
# --------------------------
# tc_extract
# --------------------------
class TCExtractor:
    def __init__(self):
        self.ENV = os.environ

        ihandler = InputHandler()
        ihandler.get_dut_inputs()
        tb_top = ihandler.get_DUT_info()

        self.target_dut = self.tb_top

    def get_DUT_flist(self):
        return self.target_dut

# --------------------------
# create_tb dir
# --------------------------

def create_directory_if_not_exists(tb_name, cur_path, time_info):
    dir_path = os.path.join(cur_path, f"{tb_name}_{time_info}")
    
    if not os.path.exists(dir_path):
        os.makedirs(dir_path)
        print(f"\033[32mDirectory Location\033[0m   : \033[34m'{dir_path}' created.\033[0m")
    else:
        print(f"\033[32mDirectory Location\033[0m   : \033[31m'{dir_path}' already exists.\033[0m")


# --------------------------
# Parsing user argument for testbench compilation
# --------------------------
def parse_arguments():
    parser = argparse.ArgumentParser(description='Testbench Compilation Script')

    parser.add_argument('-tb', '--testbench', default='artix_wrapper',
                        help='Options for specifying the testbench name')
    parser.add_argument('-s', '--simtool', default='vcs',
                        help='Options for specifying the testbench compilation tool. Enter \033[32mvcs\033[0m to use vcs or \033[32mxm\033[0m, \033[32mxcelium\033[0m to use xcelium')
    parser.add_argument('-b', '--gls_block', nargs='+',
                        help='Options for specifying the netlist block for netlist simulation')
    parser.add_argument('-c', '--corner',
                        help='Options for specifying simulation corners. Each corner is separated by the options \033[32mwst\033[0m, \033[32mbst\033[0m, \033[32mtyp\033[0m')
    parser.add_argument('-d', '--define', nargs='+',
                        help='Options for specifying the user specific define')
    parser.add_argument('--debug', action='store_true',
                        help='Debug option for debugging this script')
    parser.add_argument('--virt_cpu', action='store_true')
    parser.add_argument('--dir', default = '')

    args = parser.parse_args()
    return args

# --------------------------
##### Distinguish between RTL, PRE, POST
# --------------------------
def determine_simulation_type(args):
    if args.gls_block and args.corner:
        return 'post-sim'
    elif args.gls_block and args.corner is None:
        return 'pre-sim'
    elif args.gls_block is None and args.corner is None:
        return 'rtl-sim'
    else:
        print('\033[31mError\033[0m: Post-simulation SDF file not specified.')
        print('\033[31m##### tb_compile debug mode #####\033[0m')
        return ''

# --------------------------
# run makefile
# --------------------------

def run_make_target(target):
    try:
        run_make_path = os.getcwd()
        # make 명령어를 실행
        result = subprocess.run(['make', target], check=True, capture_output=True, text=True)
        # 명령어의 출력 결과를 출력
        print(result.stdout)
        os.chdir(run_make_path)
    except subprocess.CalledProcessError as e:
        print(f"error executing make {target}: {e}")
        print(e.stdout)
        print(e.stderr)

# --------------------------
##### Compile Command Execution #####
# --------------------------
def compile_command_execution(cmd, error_cnt, work_dir, args, sim_type):
    current_path = os.getcwd()
    os.chdir(work_dir)

    if error_cnt > 0:
        sys.exit(1)

    sysCmd(cmd)
    os.chdir(current_path)

# --------------------------
# LOG for Debug Mode (input option + simulation information)
# --------------------------
def input_info_log(log_path, sim_type, script_args):
    tb_compile_file_path = os.path.abspath(__file__)
    log_file_path = f"{log_path}/tb_compile.log"
    
    # input simulation option 
    input_content = (
        "\033[30;42;1m############################################## User Simulation Option ##############################################\033[0m"
        f"\n\033[32mSimulation Type \033[0m     : {sim_type}\n"
        f"\033[32mDefine            \033[0m   : {script_args.define}\n"
        f"\033[32mDebug Mode        \033[0m   : {script_args.debug}\n"
        f"\033[32mVirtual CPU       \033[0m   : {script_args.virt_cpu}\n"
        f"\033[32mCorner Type       \033[0m   : {script_args.corner}\n"
        f"\033[32mNetlist Blocks    \033[0m   : {script_args.gls_block}\n"
        "\033[30;42;1m####################################################################################################################\033[0m\n\n\n"
        "\033[37;44;1m################################################### Command Log ####################################################\033[0m"
         )

    # information 
    info_content = (
        "\033[30;47;1m####################################################################################################################\033[0m\n\n\n"
        "\033[30;46;1m################################################### Information ####################################################\033[0m"
        f"\033[32m\nCompile File Path  \033[0m  : {tb_compile_file_path}\n"
        f"\033[32mTestbench            \033[0m: {script_args.testbench}\n"
        f"\033[32mSimulation Tool      \033[0m: {script_args.simtool}\n"
        "\033[30;46;1m####################################################################################################################\033[0m\n\n\n"
    )

    content = info_content + input_content

    clean_content = remove_ansi_escape_codes(content)

    # 로그 파일에 기록
    with open(log_file_path, 'a') as log_file:
        log_file.write(clean_content)

    # 터미널에 출력
    print(content)

# --------------------------
# ANSI escape 코드 제거 함수
# --------------------------
def remove_ansi_escape_codes(text):
    ansi_escape_pattern = re.compile(r'\x1B\[[0-?9;]*[mK]')
    return ansi_escape_pattern.sub('', text)

# --------------------------
# LOG for Debug Mode (commmand log)
# --------------------------
def cmd_log(log_path, tb_compile_cmd, cmd_name):
    if tb_compile_cmd:
        log_file_path = f"{log_path}/tb_compile.log"

        formatted_cmd = ""
        split_cmd = tb_compile_cmd.split()
        skip_newline = False  # 줄 바꿈을 생략할지 여부를 체크하는 변수
        
        for i, line in enumerate(split_cmd):
            if skip_newline:
                formatted_cmd += f" {line} \\\n"
                skip_newline = False
            else:
                if line in ['-l', '-f', '-top', '-o', '-sdf']:
                    formatted_cmd += f"   {line}"
                    skip_newline = True  # 다음 명령어는 줄 바꿈을 하지 않음
                else:
                    formatted_cmd += f"   {line} \\\n"

        # 최종 포맷으로 Command Log 작성
        command = (
            "\n"
            f"\033[34m{cmd_name} Options \033[0m{{\n"
            f"{formatted_cmd}"
            "}\n"
        )

        clean_command = remove_ansi_escape_codes(command)

        # 로그 파일에 기록
        with open(log_file_path, 'a') as log_file:
            log_file.write(clean_command)

        # 터미널에 출력
        print(command)

    else :
        None

# --------------------------
# LOG for Debug Mode (simulation command)
# --------------------------
def sim_cmd(log_path, compile_command):
    log_file_path = f"{log_path}/tb_compile.log"

    command = (
        "\033[37;44;1m####################################################################################################################\033[0m\n\n"
        "\033[37;45;1m############################################### Simulation Command #################################################\033[0m"
        "\n\n"
        "\033[35;1m[TB Compile Command]\033[0m\n"
        f"{compile_command}"
        "\n"
    )

    clean_command = remove_ansi_escape_codes(command)

    # 로그 파일에 기록
    with open(log_file_path, 'a') as log_file:
        log_file.write(clean_command)

    # 터미널에 출력
    print(command)

def print_debug_message(work_dir, sim_type, tb_common_cmd, tb_virt_cpu_cmd, tb_post_sim_cmd, tb_rtl_sim_cmd, tb_sdf_cmd, tb_post_sim_tcheck_cmd, tb_compile_top, tb_user_define, tb_compile_deposit_define, tb_post_sim_define, tb_post_sim_nospecify_cmd, tb_compile_args, tb_compile_cmd):
    input_info_log(work_dir, sim_type, tb_compile_args)

    cmd_log(work_dir, tb_common_cmd, "Common")
    print("\033[34;1m############################################### Options to be added #################################################\033[0m")
    if tb_compile_args.virt_cpu:
        cmd_log(work_dir, tb_virt_cpu_cmd, "Virtual CPU")
    else : 
        cmd_log(work_dir, tb_virt_cpu_cmd, "Non-Virtual CPU")
    cmd_log(work_dir, tb_post_sim_cmd, "Post-Sim")
    cmd_log(work_dir, tb_rtl_sim_cmd, "RTL-Sim timing")
    cmd_log(work_dir, tb_sdf_cmd, "gls_block sdf") 
    cmd_log(work_dir, tb_post_sim_tcheck_cmd, "tcheck")
    cmd_log(work_dir, tb_user_define, "user define")
    cmd_log(work_dir, tb_compile_deposit_define, "deposit define")
    cmd_log(work_dir, tb_post_sim_define, "post sim define")
    cmd_log(work_dir, tb_post_sim_nospecify_cmd, "nospecify")
    cmd_log(work_dir, tb_compile_top, "Top Module")

    sim_cmd(work_dir, tb_compile_cmd)

    if os.environ.get('MAIN_APP') != 'AWorldMagic':
        print('\033[34;1mStart the testbench compilation\033[0m')
        while True:
            debug_input = input("\033[30;43;1mPress 'q' to quit, or any other key to continue:\033[0m")
            if debug_input.lower() == 'q':
                print('\033[31;1mExiting the tb_compile script\033[0m')
                sys.exit(1)
            else:
                print('\033[34;1mStart the testbench compilation\033[0m')
                break

# --------------------------
# Main
# --------------------------
def main ():
    current_time = datetime.datetime.now().strftime("%m%d_%H%M")
    current_path = os.getcwd()

    print ('\033[30;43;1m################################################# Simulation Start #################################################\033[0m \n')
    print ('\033[30;47;1m################################################# Create Directory #################################################\033[0m ')

##### Parsing user argument for testbench compilation
    tb_compile_args = parse_arguments()
    tb_top = tb_compile_args.testbench

    if os.environ.get('MAIN_APP') == 'AWorldMagic':
        work_dir = os.environ.get('AWM_MAKE_TB_PATH', '')
        if not work_dir:
            raise EnvironmentError('MAIN_APP=AWorldMagic requires AWM_TB_PATH')
        if not os.path.exists(work_dir):
            os.makedirs(work_dir)
    elif tb_compile_args.dir:
        work_dir = current_path + '/' + tb_compile_args.dir
        if not os.path.exists(work_dir):
            os.makedirs(work_dir)
    else:
        work_dir = '%s/%s_%s' % (current_path, tb_top, current_time)
        create_directory_if_not_exists(tb_compile_args.testbench, current_path, '%s' % (current_time))

    os.chdir(work_dir)

##### Distinguish between RTL, PRE, POST
    sim_type = determine_simulation_type(tb_compile_args)

##### Generate verilator testbench command
    error_cnt = 0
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

    tb_virt_cpu_cmd = ""
    tb_post_sim_cmd = ""
    tb_rtl_sim_cmd = ""
    tb_sdf_cmd = ""
    tb_compile_deposit_define = ""
    tb_post_sim_define = ""
    tb_post_sim_tcheck_cmd = ""
    tb_post_sim_nospecify_cmd = ""
    tb_compile_top = f'--top-module {top_module} '

##### Compile Command Sum #####
    tb_compile_cmd = tb_common_cmd 

##### Compile Command Log & Display #####
    if tb_compile_args.debug:
        print_debug_message(work_dir, sim_type, tb_common_cmd, tb_virt_cpu_cmd, tb_post_sim_cmd, tb_rtl_sim_cmd, tb_sdf_cmd, tb_post_sim_tcheck_cmd, tb_compile_top, tb_user_define, tb_compile_deposit_define, tb_post_sim_define, tb_post_sim_nospecify_cmd, tb_compile_args, tb_compile_cmd)

##### Compile Command Execution #####
    compile_command_execution(tb_compile_cmd, error_cnt, work_dir, tb_compile_args, sim_type)

# --------------------------
# Run of Main
# --------------------------
if __name__ == '__main__' :
    ENV = os.environ
    ENV['PYTHONDONTWRITEBYTECODE'] = '1'

    main()

