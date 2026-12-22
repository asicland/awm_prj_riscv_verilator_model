CURENT_DIR := $(shell pwd)
PRJROOT := $(shell realpath $(CURENT_DIR)/../..)

.PHONY: tb run clean

tb: 
	@echo "Running: python3 ${REPO_TOOL}/bin/make_tb.py"
	@/usr/bin/python3 ${REPO_TOOL}/bin/make_tb.py 

run:
	@echo "Running: python3 ${REPO_TOOL}/bin/make_run.py"
	@/usr/bin/python3 ${REPO_TOOL}/bin/make_run.py 

