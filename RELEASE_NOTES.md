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

## Source Provenance

The bundled Ubuntu library sources were collected using
the matching installed package versions.

AppImage runtime binary identity and archive checksums were
verified. Runtime dependency source reconstruction details
are included in the third-party source archive.

Exact static dependency reproducibility has not been established.
