# Shared Makefiles — read before editing

This file is downloaded into each project's `.make/` directory along with the
shared makefiles.

## If you are inside a project's `.make/` directory

**Do not edit anything in `.make/`.** These files are downloaded copies of the
[san-ye-zi/makefiles](https://github.com/san-ye-zi/makefiles) repo. The
directory is gitignored, and `make update-makefiles` deletes and re-downloads
it, so local edits are lost and never reach the other projects.

To change a shared target or script:

1. Make the change in the makefiles repo (locally, `../makefiles` next to the
   project), commit it, and push it to `main`.
2. In the project, run `make update-makefiles` to pull the new version.

Project-specific settings (dart-defines, secrets, extra targets, overrides of
`config.mk` variables) go in the project's own `Makefile`, not in `.make/`.

## If you are in the makefiles repo itself

This is the source of truth, so edit freely. Keep `template-flutter.mk`'s
`REMOTE_RESOURCES` in sync when you add or remove files.
