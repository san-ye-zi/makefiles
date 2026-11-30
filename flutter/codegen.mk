#==============================================================================
# File:        flutter/codegen.mk
# Version:     1.1.0
# Updated:     2026-02-22
# Description: Drift code generation (codegen, codegen-watch)
# Requires:    config.mk; build_runner in dev_dependencies
# Source:      https://github.com/san-ye-zi/makefiles/blob/main/flutter/codegen.mk
#
# Managed file: do not edit it inside a project's .make/ directory. Change it in
# the makefiles repo, then run `make update-makefiles` (see CLAUDE.md).
#==============================================================================

# Check which tools are available
DART_EXISTS := $(shell command -v $(DART) 2>/dev/null)

# Define Dart-based targets only if Dart exists
ifdef DART_EXISTS
.PHONY: codegen codegen-watch setup

#==============================================================================
#  Code Generation
#==============================================================================

codegen: ## Run Drift code generation (after changing table definitions)
	@$(DART) run build_runner build --delete-conflicting-outputs

codegen-watch: ## Watch for changes and regenerate Drift code
	@$(DART) run build_runner watch --delete-conflicting-outputs
endif
