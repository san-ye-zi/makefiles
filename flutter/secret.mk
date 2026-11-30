#==============================================================================
# File:        flutter/secret.mk
# Version:     1.1.0
# Updated:     2026-11-30
# Description: Secrets setup and validation (secrets-setup, secrets-check)
# Requires:    config.mk; project Makefile loads $(SECRETS_FILE) and builds
#              SECRETS_DEFINES (see template-flutter.mk)
# Source:      https://github.com/san-ye-zi/makefiles/blob/main/flutter/secret.mk
#
# Managed file: do not edit it inside a project's .make/ directory. Change it in
# the makefiles repo, then run `make update-makefiles` (see CLAUDE.md).
#==============================================================================

# Defaults; the project Makefile normally sets these before the includes.
SECRETS_FILE ?= .env
SECRETS_EXAMPLE_FILE ?= .env.example

.PHONY: secrets-setup secrets-check

secrets-setup: ## Create the local secrets file from the example template
	@if [ -f $(SECRETS_FILE) ]; then \
		echo "⚠️  $(SECRETS_FILE) already exists. Delete it first to recreate it from $(SECRETS_EXAMPLE_FILE)."; \
	elif [ ! -f $(SECRETS_EXAMPLE_FILE) ]; then \
		echo "❌ $(SECRETS_EXAMPLE_FILE) not found."; exit 1; \
	else \
		cp $(SECRETS_EXAMPLE_FILE) $(SECRETS_FILE); \
		echo "✅ Created $(SECRETS_FILE) from $(SECRETS_EXAMPLE_FILE)"; \
		echo "📝 Next: fill in real values in $(SECRETS_FILE). Never commit it to git."; \
	fi

# Compares key names only; values are never printed.
secrets-check: ## Check that every key in the example template exists in the secrets file
	@echo "🔍 Checking $(SECRETS_FILE) against $(SECRETS_EXAMPLE_FILE)..."
	@if [ ! -f $(SECRETS_FILE) ]; then \
		echo "❌ $(SECRETS_FILE) not found. Run: make secrets-setup"; exit 1; \
	fi
	@if [ ! -f $(SECRETS_EXAMPLE_FILE) ]; then \
		echo "✅ $(SECRETS_FILE) exists ($(SECRETS_EXAMPLE_FILE) not found, nothing to compare)"; exit 0; \
	fi
	@keys() { sed -n 's/^[[:space:]]*\(export[[:space:]]\{1,\}\)\{0,1\}\([A-Za-z_][A-Za-z0-9_]*\)[[:space:]]*=.*/\2/p' "$$1" | sort -u; }; \
	empty() { sed -n 's/^[[:space:]]*\(export[[:space:]]\{1,\}\)\{0,1\}\([A-Za-z_][A-Za-z0-9_]*\)[[:space:]]*=[[:space:]]*$$/\2/p' "$$1" | sort -u; }; \
	tmp=$$(mktemp -d); trap 'rm -rf "$$tmp"' EXIT; \
	keys $(SECRETS_EXAMPLE_FILE) > "$$tmp/example"; \
	keys $(SECRETS_FILE) > "$$tmp/local"; \
	empty $(SECRETS_FILE) > "$$tmp/empty"; \
	missing=$$(comm -23 "$$tmp/example" "$$tmp/local"); \
	blank=$$(comm -12 "$$tmp/example" "$$tmp/empty"); \
	if [ -n "$$blank" ]; then \
		echo "⚠️  Empty in $(SECRETS_FILE) (OK only if the app has a fallback):"; \
		echo "$$blank" | sed 's/^/     /'; \
	fi; \
	if [ -n "$$missing" ]; then \
		echo "❌ Missing from $(SECRETS_FILE):"; \
		echo "$$missing" | sed 's/^/     /'; \
		exit 1; \
	fi; \
	echo "✅ All keys from $(SECRETS_EXAMPLE_FILE) are present in $(SECRETS_FILE)"
