# Changelog

## [Unreleased]

## [2.1.0] - 2027-01-01

### Added
- A `##type/subtype` suffix on a file path sets the MIME type of the attachment.

### Fixed
- Attachment names keep their spaces and tabs.
- Files are sent as normal attachments, not as inline content.
- The MIME type of `.epub` files is `application/epub+zip`.

## [2.0.0] - 2026-12-30

### Added
- Codex plugin support via `.codex-plugin/` and `.agents/plugins/` manifests.
- Claude Code plugin support via `.claude-plugin/` manifests and `skills/send-email-via-mailjet/SKILL.md`.
- Marketplace configuration for one-command installation in Claude Code.
- CI tests on Linux and macOS with Python 3.9 and the latest Python 3.

- `scripts/test-in-container.sh` and `compose.yaml` to run the tests locally.
- A new commit in a pull request cancels the CI runs of earlier commits.

### Fixed
- The script runs on Python 3.9.
- The `.env` file is read as UTF-8, with or without a byte order mark.
- Characters that the console cannot show no longer stop the script.

### Changed
- **Breaking:** the two skills are merged into one, `send-email-via-mailjet`, in `skills/send-email-via-mailjet/`.
- **Breaking:** `MJ_APIKEY_PUBLIC` is renamed to `MJ_API_KEY`, and `MJ_APIKEY_PRIVATE` is renamed to `MJ_SECRET_KEY`.
- **Breaking:** Environment variables renamed from `MAIL_*` to `MJ_*` prefix for consistency:
  - `MAIL_FROM` → `MJ_FROM`
  - `MAIL_TO` → `MJ_TO`
  - `MAIL_SUBJECT` → `MJ_SUBJECT`
  - `MAIL_BODY` → `MJ_BODY`
  - `MAIL_FILES_N` → `MJ_FILES_N`
- Mail send flow now normalizes comma-separated recipients and sends one request per address.
- Plugin version is `2.0.0` for Claude Code and Codex.

### Migration
If you have an existing `.env` file, rename your variables from `MAIL_*` to `MJ_*`. Then rename `MJ_APIKEY_PUBLIC` to `MJ_API_KEY` and `MJ_APIKEY_PRIVATE` to `MJ_SECRET_KEY`.
