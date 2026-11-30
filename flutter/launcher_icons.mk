#==============================================================================
# File:        flutter/launcher_icons.mk
# Version:     1.1.0
# Updated:     2026-02-22
# Description: App icon generation (icons)
# Requires:    config.mk; flutter_launcher_icons in dev_dependencies
# Source:      https://github.com/san-ye-zi/makefiles/blob/main/flutter/launcher_icons.mk
#
# Managed file: do not edit it inside a project's .make/ directory. Change it in
# the makefiles repo, then run `make update-makefiles` (see CLAUDE.md).
#==============================================================================

# Check which tools are available
DART_EXISTS := $(shell command -v $(DART) 2>/dev/null)

# Define Dart-based targets only if Dart exists
ifdef DART_EXISTS
.PHONY: icons

icons: ## Generate app icons
	@echo "🎨 Generating app icons..."
	@$(DART) run flutter_launcher_icons
	@echo "✅ Icons generated"
endif
