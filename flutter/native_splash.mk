#==============================================================================
# File:        flutter/native_splash.mk
# Version:     1.1.0
# Updated:     2026-02-22
# Description: Native splash screen generation (splash)
# Requires:    config.mk; flutter_native_splash in dev_dependencies
# Source:      https://github.com/san-ye-zi/makefiles/blob/main/flutter/native_splash.mk
#
# Managed file: do not edit it inside a project's .make/ directory. Change it in
# the makefiles repo, then run `make update-makefiles` (see CLAUDE.md).
#==============================================================================

# Check which tools are available
DART_EXISTS := $(shell command -v $(DART) 2>/dev/null)

# Define Dart-based targets only if Dart exists
ifdef DART_EXISTS
.PHONY: splash

splash: ## Regenerate native splash screen assets
	@echo "🌅 Regenerating native splash screen assets..."
	@$(DART) run flutter_native_splash:create
	@echo "✅ Native splash screen assets regenerated"
endif