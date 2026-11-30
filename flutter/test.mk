#==============================================================================
# File:        flutter/test.mk
# Version:     1.0.0
# Updated:     2026-01-14
# Description: Tests, golden updates and coverage
# Requires:    config.mk
# Source:      https://github.com/san-ye-zi/makefiles/blob/main/flutter/test.mk
#
# Managed file: do not edit it inside a project's .make/ directory. Change it in
# the makefiles repo, then run `make update-makefiles` (see CLAUDE.md).
#==============================================================================

.PHONY: test test-watch test-golden coverage

test: ## Run tests
	@echo "🧪 Running tests..."
	@$(FLUTTER) test

test-watch: ## Run tests in watch mode
	@$(FLUTTER) test --watch

test-golden: ## Update golden files
	@echo "🖼️  Updating golden files..."
	@$(FLUTTER) test --update-goldens
	@echo "✅ Golden files updated"

coverage: ## Generate test coverage
	@echo "📊 Generating coverage..."
	@$(FLUTTER) test --coverage
	@echo "✅ Coverage report: $(COVERAGE_DIR)/lcov.info"
