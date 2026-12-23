# RaviXTerm v1.1.0

## What's New

- Modular command execution and background job architecture.
- Improved file transfer management with SHA-256 verification.
- Safer remote file editing and conflict detection.
- Verified deployment and rollback workflows.
- Improved remote file explorer and directory handling.
- Independent Quick Command Desk and Advanced Developer docks.
- Improved session lifecycle and terminal stability.
- Enhanced command safety and bounded logging.
- Improved SSH host verification and reconnect handling.
- Qt 5.12 compatibility and window resizing fallback.
- BusyBox compatibility with supported remote Python fallback.
- Improved backup handling and long filename support.

## Installation

- Portable Linux x86_64 AppImage.
- Offline installer and uninstaller.
- No sudo required.
- Qt and QTermWidget libraries bundled.
- FUSE-free execution enabled by default.
- Existing user settings preserved.

## Validation

- All 14 automated regression suites passed.
- All 13 BusyBox-specific tests passed.
- GUI lifecycle regression tests passed.
- Installer, reinstallation and uninstall tests passed.
- SHA-256 package verification passed.

## System Requirements

- Linux x86_64.
- glibc 2.31 or newer.
- Python 3.8 or newer.
- X11 or XWayland desktop session.
- Additional external utilities for particular features.

## Known Limitations

- Cross-distribution validation remains incomplete.
- Full manual functional testing was skipped.
- Older BusyBox boards may require GNU coreutils or
  Python 3 with renameat2 support.
- ARM64 and musl-based distributions are not supported
  by this release package.

---

# Changelog

All notable public changes to RaviXTerm will be documented in this file.

## [1.0.0] - 2026-09-15

First public Linux x86_64 release.

### Included

- Qt/QTermWidget real PTY terminal workflow.
- Multi-tab and split-terminal support.
- SSH profile and board workflows.
- Remote file operations and remote file editing.
- Service Manager and log workflows.
- Quick Deploy workflow.
- Developer command, process, network, serial, and diagnostic tools.
- Target-aware destructive-command Safety Guard.
- Responsive desktop interface and persistent settings.
- Portable AppImage distribution.
- Per-user installer and uninstaller.
- SHA-256 checksums for published release artifacts.
