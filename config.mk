#==============================================================================
# File:        config.mk
# Version:     1.1.0
# Updated:     2026-11-30
# Description: Default tool paths, directories and settings (FVM-aware)
# Requires:    none (included first)
# Source:      https://github.com/san-ye-zi/makefiles/blob/main/config.mk
#
# Managed file: do not edit it inside a project's .make/ directory. Change it in
# the makefiles repo, then run `make update-makefiles` (see CLAUDE.md).
#==============================================================================

# Tools
# A project can override these by setting them in its Makefile before the
# includes. Otherwise, if the project uses FVM (.fvm/flutter_sdk exists), pin to
# that SDK instead of whatever `flutter` is on PATH: terminals opened before a
# version bump keep the old SDK on PATH.
FVM_SDK_BIN := .fvm/flutter_sdk/bin
ifneq ($(wildcard $(FVM_SDK_BIN)/flutter),)
  FLUTTER ?= $(FVM_SDK_BIN)/flutter
  DART ?= $(FVM_SDK_BIN)/dart
endif
FLUTTER ?= flutter
DART ?= dart
PYTHON ?= python3

# Directories
LIB_DIR := lib
TEST_DIR := test
COVERAGE_DIR := coverage
L10N_DIR := lib/l10n
SCRIPTS_DIR := .make/scripts

# Settings
LINE_LENGTH := 80

# Colors for output (optional)
COLOR_RESET := \033[0m
COLOR_GREEN := \033[32m
COLOR_YELLOW := \033[33m
COLOR_BLUE := \033[36m
COLOR_RED := \033[31m
