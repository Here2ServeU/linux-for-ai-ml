# Chapter 03: Keep It Alive
#   make local / reset / clean      Stage 1  your lab, on your laptop (free)
#   make check                      Stage 2  the automated check, same as CI (free)
# Every target runs a plain command. The README shows it in "Do it by hand first".

SHELL := /bin/bash
ROOT  := $(abspath .)
LAB   ?= $(HOME)/ai-lab

.DEFAULT_GOAL := help
.PHONY: help tools local reset clean check

help: ## List the commands
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "  make %-8s %s\n", $$1, $$2}'

tools: ## Check your machine (every line should say OK)
	bash $(ROOT)/../setup/doctor.sh

local: ## Stage 1: build the lab at ~/ai-lab
	cd $(ROOT)/stage-1-local && python3 make_lab.py --dir $(LAB)

reset: ## Stage 1: rebuild the lab fresh, to practise again
	cd $(ROOT)/stage-1-local && python3 make_lab.py --reset --dir $(LAB)

clean: ## Stage 1: remove the lab and stop its processes
	cd $(ROOT)/stage-1-local && python3 make_lab.py --clean --dir $(LAB)

check: ## Stage 2: solve a throwaway copy of the lab end to end (never touches yours)
	bash $(ROOT)/tests/e2e.sh
