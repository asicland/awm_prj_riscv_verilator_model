#! /usr/bin/env python3
import sys
import os
import subprocess
import xml.etree.ElementTree as ET
from datetime import datetime


def sysCmd(cmd):
    sysCmd = str(cmd)
    process = subprocess.Popen(sysCmd, shell=True)
    try:
        process.wait()
    except KeyboardInterrupt:
        process.terminate()
        process.wait()


def create_directory_if_not_exists(path, tb_info):
    dir_path = os.path.join(path, f"{tb_info}")

    if not os.path.exists(dir_path):
        os.makedirs(dir_path)
        print(f"\033[92mDirectory '{dir_path}' created.\033[0m")
    else:
        print(f"\033[92mDirectory '{dir_path}' already exists.\033[0m")


def generate_command():
    test = ENV['TEST']
    exe = os.path.join(ENV['SEL_DIR'], 'output_verilator', 'riscv_soc')
    elf = os.path.join(ENV['SEL_DIR'], test, f'{test}.elf')
    return f'"{exe}" "{elf}"'


def run_simulation_execution(cmd, current_time):
    run_path = os.getcwd()
    os.chdir('%s/%s_%s' % (ENV['SEL_DIR'], ENV['TEST'], current_time))
    print("\033[31mChange your run path at %s\033[0m" % os.getcwd())

    try:
        sysCmd(cmd)
    except KeyboardInterrupt:
        print("Simulation interrupted by user")

    os.chdir(run_path)
    sys.exit()


def load_plusargs():
    test = ENV['TEST']
    xml_path = os.path.join(ENV['REPO_SIM'], 'sim', 'test_case.xml')
    if not os.path.isfile(xml_path):
        print(f'ERROR: test_case.xml not found: {xml_path}\n')
        sys.exit(1)

    try:
        root = ET.parse(xml_path).getroot()
    except ET.ParseError as e:
        print(f'ERROR: failed to parse {xml_path}: {e}\n')
        sys.exit(1)

    for testcases in root.findall('Testcases'):
        name_el = testcases.find('Testcase')
        if name_el is None or (name_el.text or '').strip() != test:
            continue
        plusarg_el = testcases.find('Plusarg')
        plusarg_text = '' if plusarg_el is None or plusarg_el.text is None else plusarg_el.text.strip()
        return plusarg_text.split() if plusarg_text else []

    print(f'ERROR: test case not found in {xml_path}: {test}\n')
    sys.exit(1)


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
    cmd.extend(load_plusargs())
    print('\033[32mTestcase build     \033[0m : ', ' '.join(cmd))
    try:
        subprocess.run(cmd, check=True)
    except subprocess.CalledProcessError as e:
        print(f"Error building testcase {test}: {e}")
        sys.exit(e.returncode or 1)


def require_env(name):
    if ENV.get(name, '') == '':
        print(f'ERROR: {name} is not set\n')
        sys.exit(1)


def main():
    current_time = datetime.now().strftime('%m%d_%H%M')

    require_env('TEST')
    require_env('SEL_DIR')
    require_env('REPO_DESIGN')
    require_env('REPO_SIM')

    print('\033[32mrepo_design path    \033[0m : ', ENV.get('REPO_DESIGN', ''))
    print('\033[32mrepo_sim path       \033[0m : ', ENV.get('REPO_SIM', ''))

    create_directory_if_not_exists(ENV['SEL_DIR'], '%s_%s' % (ENV['TEST'], current_time))
    build_testcase()

    cmd = generate_command()
    run_simulation_execution(cmd, current_time)


if __name__ == '__main__':
    ENV = os.environ
    ENV['PYTHONDONTWRITEBYTECODE'] = '1'

    main()
