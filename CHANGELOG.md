# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.1.0] - 2026-11-30

### Added
- `CLAUDE.md`, downloaded into each project's `.make/`: tells agents not to
  edit the managed files there and to change the makefiles repo instead
- Metadata header (file, version, updated, description, requires, source) at
  the top of every `.mk` file and the template
- `flutter/codegen.mk`: `codegen` and `codegen-watch` (Drift / build_runner)
- `flutter/native_splash.mk`: `splash` (flutter_native_splash)
- `flutter/secret.mk` (restored): `secrets-setup` creates `.env` from
  `.env.example`; `secrets-check` reports keys missing or empty in `.env`
  without printing values
- `flutter/dev.mk`: `disk-usage` and `clean-deep`, which remove build output,
  Pods, Gradle caches and the project's own Xcode DerivedData to free space
- `flutter/fastlane.mk`: `ios-screenshots-iphone`, `ios-screenshots-ipad` and
  `ios-generate-certs`
- `config.mk`: use the project's FVM SDK (`.fvm/flutter_sdk/bin`) when present

### Changed
- **Breaking:** `flutter/launcher_icons.mk`: `gen-icons` renamed to `icons`
- `flutter/fastlane.mk`: commands run through a login shell (`bash -lc`) so
  the project's pinned Ruby is used instead of the caller's active one;
  `ios-screenshots` uploads iPhone then iPad, one device family at a time
- `config.mk`: tool variables (`FLUTTER`, `DART`, `PYTHON`) use `?=`, so a
  project can override them in its Makefile before the includes
- `template-flutter.mk`: tracks `main` instead of `v1.0.0`; `REMOTE_RESOURCES`
  lists `CLAUDE.md`, `flutter/secret.mk`, `flutter/native_splash.mk` and
  `flutter/codegen.mk`

### Fixed
- `format-check` no longer rewrites files (added `--output=none`); it only
  reports and fails when formatting is needed. This also affected `lint` and
  `check`
- A `FLUTTER` override set in a project's Makefile (e.g. `fvm flutter`) was
  silently reset by `config.mk`

### Removed
- `template.mk`: superseded by `template-flutter.mk`

## [1.0.0] - 2026-02-21
- Initial Makefiles project with flutter

[Unreleased]: https://github.com/san-ye-zi/makefiles/compare/v1.1.0...HEAD
[1.1.0]: https://github.com/san-ye-zi/makefiles/compare/v1.0.0...v1.1.0
[1.0.0]: https://github.com/san-ye-zi/makefiles/releases/tag/v1.0.0
