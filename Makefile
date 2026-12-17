# Linux for AI/ML Systems: top-level commands.
# Each chapter has its own Makefile (make local / reset / clean / check).

SHELL    := /bin/bash
CHAPTERS := $(sort $(wildcard chapter-*))

.DEFAULT_GOAL := help
.PHONY: help tools check

help: ## List the commands
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "  make %-6s %s\n", $$1, $$2}'
	@echo ""
	@echo "  To do a lab, go into its chapter first, for example:"
	@echo "      cd chapter-01-the-machine-under-your-model && make help"

tools: ## Check your machine (every line should say OK)
	bash setup/doctor.sh

check: ## Run every chapter's Stage 2 check (the same thing CI runs)
	@set -e; for c in $(CHAPTERS); do echo "== $$c"; $(MAKE) --no-print-directory -C $$c check; done
	@echo "All chapters: GREEN"
