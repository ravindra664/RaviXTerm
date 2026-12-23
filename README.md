# RaviXTerm

### Developer Operations Terminal for Linux

![Version](https://img.shields.io/badge/version-1.1.0-blue)
![Platform](https://img.shields.io/badge/platform-Linux%20x86__64-orange)
![License](https://img.shields.io/badge/license-GPL-green)

RaviXTerm is a desktop terminal and remote device management
application designed for embedded Linux engineers, developers,
system administrators and IoT development workflows.

## Quick Installation

    curl -fsSL https://raw.githubusercontent.com/ravindra664/RaviXTerm/v1.1.0/install.sh | bash

Run as a normal user. No sudo is required.

## Features

- Multi-tab terminal and split-pane workspace
- SSH connection and profile management
- Local and remote file explorer
- Remote file editing
- Verified file transfers with SHA-256 checks
- SCP upload and download
- Service manager and live logs
- Process manager
- Embedded board diagnostics
- Quick Command Desk
- Advanced Developer workflows
- Deployment and rollback tools
- Folder synchronization and file comparison
- Serial communication tools
- Command safety guard
- Terminal themes and workspace persistence

## Download

[Download RaviXTerm v1.1.0](https://github.com/ravindra664/RaviXTerm/releases/tag/v1.1.0)

Available packages include the portable AppImage,
offline installer, checksums and source archives.

## System Requirements

- Linux x86_64
- glibc 2.31 or newer
- Python 3.8 or newer
- X11 or XWayland desktop session
- SSH, SCP and other utilities for relevant features

Qt and QTermWidget libraries are bundled.

## Launch

    ~/.local/bin/ravixterm

RaviXTerm is also available from the application menu.

## Uninstall

    bash ~/.local/opt/RaviXTerm/uninstall.sh

Existing user settings and saved profiles are preserved.

## Validation

- 14/14 automated regression suites passed.
- 13/13 BusyBox-specific regression tests passed.
- GUI lifecycle regression tests passed.
- Installer and uninstaller automated tests passed.
- SHA-256 package verification passed.

## Known Limitations

Full manual functional testing and cross-distribution
validation have not been completed.

Older BusyBox boards may require GNU coreutils or
Python 3 with renameat2 support for some file operations.

ARM64 and musl-based distributions are not supported
by this release package.

## License and Source Code

See the LICENSE file and corresponding source archives
accompanying the release.

Third-party components retain their respective licenses.
