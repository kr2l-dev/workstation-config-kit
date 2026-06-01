# Repository Guidelines

## Project Structure & Module Organization

This is a portable config kit. Keep layout simple until more modules justify it.

- `modules/` contains public application configuration modules; each module keeps its own `AGENTS.md`.
- `Makefile` contains symlink install targets.
- `scripts/` contains POSIX shell install helpers.

Do not add private keys, tokens, passwords, private IPs, history, or state.

## Build, Test, and Development Commands

- `make help` lists available targets.
- `make install` installs all modules.
- `make -n <target>` prints commands without changing files.

There is no build step; this stores configs and install helpers.

## Coding Style & Naming Conventions

Prefer POSIX shell and Make syntax. Use tabs for recipes, quote paths, and avoid variables unless reused. Do not prefix install commands with `@`; users should see what runs. Keep install logs colored but readable.

Keep configs portable across macOS and Linux. Prefer per-file symlinks, so local files can coexist beside managed files. Install targets move existing file targets to `.backup`; keep symlinks only when they already point to the expected source. Put local overrides in include directories or ignored local files.

New modules must use `modules/<tool>/`, define an explicit root `Makefile` target, and document module-specific install and validation rules in `modules/<tool>/AGENTS.md`.

## Testing Guidelines

No test framework is configured. Validate changes with dry runs and syntax checks:

```sh
make -n install
sh -n scripts/link-file.sh scripts/log-module.sh
```

For new install targets, keep dry runs useful and avoid destructive ops.

## Commit & Pull Request Guidelines

There is no established commit history yet. Use short, imperative commit messages such as `Add ssh install target`.

Pull requests should describe changed config, target path, required local files, and validation output.

## Security & Configuration Tips

Public config belongs in Git; private config belongs outside Git. Use `config.d/local.conf`, `*.local`, or `local/` for personal settings, and add ignore rules before creating sensitive files.

## Agent-Specific Instructions

Communicate with the user in Russian. Write code comments, Makefile comments, and repository documentation in Russian unless an existing file clearly uses another language.

Keep the nearest `AGENTS.md` current. When adding modules, install targets, local override patterns, or validation commands, update the guide that owns that area.
