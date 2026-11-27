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
import argparse
import shutil
import multiprocessing
import xml.etree.ElementTree as ET
import signal
import subprocess
from datetime import datetime
from pathlib import Path
import select
import re
import fnmatch


# --------------------------
# sys cmd
# --------------------------
def sysCmd ( cmd, disp=0 ):
    sysCmd = str(cmd)
    process = subprocess.Popen(sysCmd, shell=True)
    try:
        process.wait()
    except KeyboardInterrupt:
        process.terminate()
        process.wait()
    if(disp>0):
        print (sysCmd + 'DONE..')


#def get_directory(dir_path, mode='latest'):
def get_directory(dir_path):
    # 지정된 디렉토리 내의 모든 하위 디렉토리 가져오기
    subdirs = [d for d in Path(dir_path).iterdir() if d.is_dir()] 

    if not subdirs:
        raise ValueError(f"No subdirectories found in {dir_path}")

    # 디렉토리들을 최신 순으로 정렬
    #subdirs.sort(key=lambda d: d.stat().st_mtime, reverse=True)
    # 디렉토리들을 오래된 순으로 정렬 (최신이 맨 아래로 오게)
    subdirs.sort(key=lambda d: d.stat().st_mtime, reverse=False)

    #if mode == 'select':
    # 디렉토리 목록을 표시
    print ('\033[31m##### AVAILABLE DIRECTORIES #####\033[0m ')
    for idx, subdir in enumerate(subdirs, start=1):
        print(f"{idx}. {subdir.name}")

    # 사용자 입력을 받아 선택된 디렉토리 반환
    while True:
        try:
            choice = int(input("\033[38;5;214mSelect version: \033[0m "))
            if 1 <= choice <= len(subdirs):
                selected_dir = subdirs[choice - 1]
                break
            else:
                print(f"Please select a number between 1 and {len(subdirs)}")
        except ValueError:
            print("Please enter a valid number.")
    return str(selected_dir)
    #elif mode == 'latest':
    #    # 가장 최신의 디렉토리를 자동으로 반환
    #    latest_subdir = subdirs[0]
    #    return str(latest_subdir)
    #else:
    #    raise ValueError("Invalid mode. Use 'select' for selection or 'latest' for the latest directory.")



# --------------------------
# Input handler
# --------------------------

class InputHandler:
    def __init__(self):
        self.ENV = os.environ
        self.dut_info = ""
        self.test_info = ""

    def get_dut_inputs(self):
       print("\033[31m!!!!!!!!!!CHECK IT!!!!!!!!!!\033[0m")
       print("If you don't insert anything, the default value is \033[32mroa_func\033[0m")
       self.dut_info = input("dut_info: ")
       if self.dut_info == '':
           self.dut_info = 'roa_func'

    def get_test_inputs(self):
        print("\033[31m#########YOU MUST BE INSERT TESTCASE NAME#########\033[0m")
        self.test_info = input("test_info: ")
        if self.test_info == '':
            print("\033[31mERROR : THERE IS NO TESTCASE!\033[0m")
            sys.exit(1)

    def get_DUT_info(self):
        return self.dut_info
   
    def get_TEST_info(self):
        return self.test_info

# --------------------------
# create_test dir
# --------------------------
def create_directory_if_not_exists(path, tb_info):
    dir_path = os.path.join(path, f"{tb_info}")
    
    if not os.path.exists(dir_path):
        os.makedirs(dir_path)
        print(f"\033[92mDirectory '{dir_path}' created.\033[0m")
    else:
        print(f"\033[92mDirectory '{dir_path}' already exists.\033[0m")
        pass

# --------------------------
# Main simulation runner
# --------------------------
def parse_arguments(tc_finder):
    """Parse command-line arguments."""
    parser = argparse.ArgumentParser()
    parser.add_argument('-tb', '--testbench', default = ENV.get('TB', ''), help='Options for specifying the testbench name')
    parser.add_argument('-tc', '--testcase', default = ENV['TEST'], help='Options for specifying the test case name')
    parser.add_argument('-s', '--simtool', default = 'vcs' , help='Options for specifying the testbench compilation tool. Enter \033[32mvcs\033[0m to use vcs or \033[32mxm\033[0m, \033[32mxcelium\033[0m to use xcelium')
    parser.add_argument('-c', '--corner', choices = ['wst', 'bst', 'typ'], help='Options for specifying simulation corners. Each corner is separated by the options \033[32mwst\033[0m, \033[32mbst\033[0m, \033[32mtyp\033[0m')
    parser.add_argument('-p', '--plusargs',default = '%s' % tc_finder.get_plusargs() , help='Options for specifying plus arguments to simulation')
    parser.add_argument('--debug', action='store_true', help='Debug option for debugging this script')
    parser.add_argument('--virt_cpu', action='store_true')
    parser.add_argument('--cpu', action='store_true')
    return parser.parse_args()

# --------------------------
# Generate command
# --------------------------
def generate_command():
    test = ENV['TEST']
    exe = os.path.join(ENV['SEL_DIR'], 'output_verilator', 'riscv_soc')
    elf = os.path.join(ENV['SEL_DIR'], test, f'{test}.elf')
    return f'"{exe}" "{elf}"'

# --------------------------
# print for debug mode
# --------------------------
def print_debug_info(grun_args, cmd):
    grun_file_path = os.path.abspath(__file__)
    print ('\033[31m##### SIMULATION ENVIRONMENT #####\033[0m')
    print ('\033[32mgrun path          \033[0m : ', grun_file_path)
    print ('\033[32mTestbench          \033[0m : ', ENV['TB'] )
    print ('\033[32mTestCase           \033[0m : ', ENV['TEST']  )
    print ('\033[32mSimulation Tool    \033[0m : ', grun_args.simtool   )
    print ('\033[32mCorner             \033[0m : ', grun_args.corner    )
    print ('\033[32mSelect Directory   \033[0m : ', ENV['SEL_DIR'])
    print ("\033[32mplus args          \033[0m : %s" % (grun_args.plusargs if grun_args.plusargs else ''))
    print ('\033[32mgrun command       \033[0m : %s' % cmd)

    #if not grun_args.virt_cpu:
    #    print ('\033[32mCPU_TestCase  \033[0m : ', cpu_testcase)

    if os.environ.get('MAIN_APP') != 'AWorldMagic':
        while True:
            debug_input = input("\033[38;5;214mPress 'q' to quit, or any other key to continue:\033[0m ")
            if debug_input == 'q':
                print('Exiting the grun script')
                sys.exit(1)
            else:
                print('Start the %s simulation using %s' % (grun_args.testcase, grun_args.simtool))
                break

# --------------------------
# Compile Command Execution
# --------------------------
def run_simulation_execution(cmd, current_time):
    run_path = os.getcwd()
    os.chdir('%s/%s_%s'% (ENV['SEL_DIR'], ENV['TEST'], current_time))
    print("\033[31mChange your run path at %s\033[0m" % os.getcwd())

    try:
        sysCmd(cmd)
    except KeyboardInterrupt:
        print("Simulation interrupted by user")

    os.chdir(run_path) 
    sys.exit()

# --------------------------
# testcase xml_extractor
# --------------------------
class TCFinder:
    def __init__(self):
        self.ENV = os.environ
        
        self.tree = ET.parse('%s/sim/test_case.xml' % self.ENV['REPO_SIM'])
        self.root = self.tree.getroot()

        try:
            self.target_test = self.ENV['TEST']
        except KeyError:
            self.ENV['TEST'] = ''
            self.target_test = self.ENV['TEST']

        self.testcase = None
        self.plusargs = None
        self.find_tc()

    def find_tc(self):
        for t_name in self.root.findall('Testcases'):
            TEST = t_name.find('Testcase').text
            if TEST == self.target_test:
                self.plusargs = t_name.find('Plusarg').text

    def get_testcase(self):
        #return self.testcase
        return dump

    def get_plusargs(self):
        return self.plusargs

# --------------------------
# run makefile
# --------------------------

def build_testcase():
    test = ENV['TEST']
    out_dir = os.path.join(ENV['SEL_DIR'], test)
    sw_dir = os.path.join(ENV['REPO_DESIGN'], 'sw', test)
    cmd = [
        'make', '-C', sw_dir,
        'PREFIX=riscv-none-elf-',
        f'ODIR={out_dir}',
        f'TEMP={out_dir}',
    ]
    print('\033[32mTestcase build     \033[0m : ', ' '.join(cmd))
    try:
        subprocess.run(cmd, check=True)
    except subprocess.CalledProcessError as e:
        print(f"Error building testcase {test}: {e}")
        sys.exit(e.returncode or 1)


# --------------------------
# Main
# --------------------------
def main ():
    current_time = datetime.now().strftime('%m%d_%H%M')
    ENV['TIME'] = current_time

##### Environment Setting
    tc_finder = TCFinder()
    ihandler = InputHandler()
    if (ENV.get('TB', '') == ''):
        ihandler.get_dut_inputs()
        ENV['TB'] = ihandler.get_DUT_info()
    else:
        pass
    if (ENV.get('TEST', '') == ''):
        ihandler.get_test_inputs()
        ENV['TEST'] = ihandler.get_TEST_info()
    else:
        pass

    print ('\033[32mrepo_design path    \033[0m : ', ENV.get('REPO_DESIGN', ''))
    print ('\033[32mrepo_sim path       \033[0m : ', ENV.get('REPO_SIM', ''))

##### Parsing user argument for simulation
    grun_args = parse_arguments(tc_finder)

    if (ENV.get('SEL_DIR', '') == ''):
        ENV['SEL_DIR'] = get_directory(os.path.join(ENV['REPO_SIM'], 'sim'))
        
    create_directory_if_not_exists(ENV['SEL_DIR'], '%s_%s' % (ENV['TEST'], current_time))

    if not grun_args.virt_cpu:
        build_testcase()

    if os.environ.get('MAIN_APP') != 'AWorldMagic':
        while True:
            user_input = input("Continue with the script? (y to continue, q to quit): ").strip().lower()
            if user_input == 'y':
                print("Continuing with the script...")
                break
            elif user_input == 'q':
                print("Exiting the script.")
                return
            else:
                print("Invalid input. Please enter 'y' to continue or 'q' to quit.")

##### Generate the simulation command
    cmd = generate_command()

##### print for debug mode
    if(grun_args.debug):
        print_debug_info(grun_args, cmd)

##### Run Simulation Execution
    run_simulation_execution(cmd, current_time)

# --------------------------
# Run of Main
# --------------------------
if __name__ == '__main__' :
    ENV = os.environ
    ENV['PYTHONDONTWRITEBYTECODE'] = '1'
           
    main()

