#==============================================================================
# File:        flutter/quality.mk
# Version:     1.1.0
# Updated:     2026-11-30
# Description: Analyze, format, fix, lint and check
# Requires:    config.mk; flutter/test.mk for check
# Source:      https://github.com/san-ye-zi/makefiles/blob/main/flutter/quality.mk
#
# Managed file: do not edit it inside a project's .make/ directory. Change it in
# the makefiles repo, then run `make update-makefiles` (see CLAUDE.md).
#==============================================================================

.PHONY: analyze format format-check fix lint check

analyze: ## Analyze code
	@echo "🔍 Analyzing code..."
	@$(DART) analyze

format: ## Format code
	@echo "✨ Formatting code..."
	@$(DART) format $(LIB_DIR)/ $(TEST_DIR)/ -l $(LINE_LENGTH)
	@echo "✅ Code formatted"

format-check: ## Check if code is formatted
	@$(DART) format $(LIB_DIR)/ $(TEST_DIR)/ -l $(LINE_LENGTH) --output=none --set-exit-if-changed

fix: ## Auto-fix issues
	@echo "🔧 Auto-fixing issues..."
	@$(DART) fix --apply
	@echo "✅ Issues fixed"

lint: analyze format-check ## Run full lint check
	@echo "✅ Lint check passed"

check: lint test ## Run all checks before committing
	@echo ""
	@echo "✅ All checks passed! Ready to commit."
