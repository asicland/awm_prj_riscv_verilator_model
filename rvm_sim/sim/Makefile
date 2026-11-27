CURENT_DIR := $(shell pwd)
PRJROOT := $(shell realpath $(CURENT_DIR)/../..)


export NETLIST_DATE := 241007

# Define paths based on PRJROOT                                                                                                                                                                                             
export MODEL           =$(REPO_DESIGN)/MODEL
export IP_LIB          =$(REPO_DESIGN)/IP_LIB
export COMMON          =$(REPO_DESIGN)/COMMON
export ROA_TOP         =$(REPO_DESIGN)/ROA_TOP
export UART0           =$(ROA_TOP)/rtl/cpuss/rtl/cpuss/alcluart0100



#################################################
        
# Add paths to PATH
export PATH :=$(PATH):$(SYNOPSYS_VCS)/bin:$(SYNOPSYS_verdi)/bin:$(SYNOPSYS_verdi)/platform/amd64/bin:$(SYNOPSYS_DC)/bin:$(SYNOPSYS_SYN)/bin

export LD_LIBRARY_PATH := $(SYNOPSYS_verdi)/share/PLI/IUS/LINUX64/ 
        
     
#################################################
### Scripts PATH (sim.py, compile.py, etc..)
#################################################
#include ../sequence/dxvp_sequence/Makefile

OBJ_FILES=$(find ${REPO_VERIFY}/sequence/dxvp_sequence/build -name "*.o")

.PHONY: verdi run clean
 
help:
	@echo -----------------------------------------------
	@echo Guide documents address in Confluence
	@echo https://asicland0405.atlassian.net/wiki/x/VQCNN
	@echo -----------------------------------------------


tb: 
	@echo "Running: python3 ${REPO_TOOL}/bin/tb_compile.py"
	@/usr/bin/python3 ${REPO_TOOL}/bin/tb_compile.py 

run:
	@echo "Running: python3 ${REPO_TOOL}/bin/tb_run.py"
	@/usr/bin/python3 ${REPO_TOOL}/bin/tb_run.py 

rom:
	@python3 ${REPO_TOOL}/bin/rom_only.py

rom_cpu:
	make -C ${REPO_SIM}/source rom