# Changelog

All notable changes to this project will be documented in this file.

## [0.1.2] - 2026-06-20

### Added

- README compatibility table for Cursor, Claude Code, Codex, Windsurf, Copilot, and others.
- Installer target `agents` for `~/.agents/skills/` (OpenAI Codex CLI / cross-agent).
- `npm run install:agents` and `npm run install:claude` scripts.

### Changed

- `-Target all` now installs to Cursor, Claude Code, and `~/.agents/skills/`.
- `setup-indie-skills` documents multi-tool paths and Codex `$` invocation.

## [0.1.1] - 2026-06-20

### Fixed

- Install scripts (`install.ps1`, `install.sh`, `bin/install.js`) now copy skills to the correct `category-skill-name` directories (e.g. `product-product-grill`) instead of `skills-*`.
- Typo in `competitor-research` skill output template.

### Added

- `bin/verify-install.js` — dry-run check for installer naming.
- Git repository initialization.

## [0.1.0] - 2026-06-20

### Added

- Initial release with 7 agent skills for indie makers.
- Cross-platform installers for Cursor and Claude Code.
- Bilingual README (English / 中文).
