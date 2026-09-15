# RaviXTerm

![Version](https://img.shields.io/badge/version-1.0.0-blue)
![Platform](https://img.shields.io/badge/platform-Linux%20x86__64-lightgrey)
![Qt](https://img.shields.io/badge/Qt-5.15.2-41CD52)

**RaviXTerm** is a Qt/QTermWidget-based Linux terminal and embedded-board development tool. It keeps normal PTY and SSH behavior while adding board management, remote file operations, deployment, service control, diagnostics, serial access, and destructive-command safety checks in one desktop application.

## Highlights

### Terminal and session workflow

- Real PTY terminal powered by QTermWidget.
- Multiple terminal tabs and split panes.
- Copy, paste, select-all, terminal search, scrollback export, zoom, and full-screen support.
- Session restore and readable tab/session identities.
- Native shell behavior for common tools such as `bash`, `top`, `vim`, `nano`, and `less`.

### SSH and board management

- SSH Connection Manager with reusable board profiles.
- Support for username, host, port, and an existing SSH identity file.
- Board Dashboard for working with saved remote targets.
- Board-aware tools follow the active local or SSH terminal context.

### Remote files

- Remote File Explorer / file-transfer workflow.
- Local and remote browsing.
- Upload and download through SSH/SCP workflows.
- Remote folder creation, rename, permissions, delete, SSH login, and terminal-in-directory operations.
- Remote File Editor for editing files from an active SSH board.

### Service and deployment tools

- Service Manager for common systemd operations such as status, start, stop, restart, enable, disable, logs, and live logs.
- Quick Deploy workflow for sending an application/artifact to a board.
- Deployment flow can include backup of the existing artifact, service stop/restart, upload, executable permission update, optional post-deploy command, and verification.

### Developer and diagnostics tools

- Command Palette.
- Saved Commands and Command History.
- Broadcast Command with per-target safety checks.
- Quick Command Desk for common Linux diagnostics.
- Process Manager.
- Network diagnostics and port inspection tools.
- Log Viewer / Smart Log Monitor workflows.
- Serial Console for common Linux serial devices.
- Workspace/session productivity tools.

### Safety

RaviXTerm includes a target-aware **Safety Guard** for destructive managed operations. Risky commands are identified before execution and confirmations show whether the target is the local laptop or a remote board.

Examples of guarded operations include destructive file removal, reboot/power actions, filesystem formatting/wipe operations, and destructive commands embedded in managed SSH/shell commands.

> RaviXTerm does not replace normal SSH shell semantics. Interactive SSH sessions remain native SSH sessions.

### User interface

- Responsive desktop interface for laptop and resized-window use.
- Dockable developer tools.
- Interface themes and terminal appearance controls.
- Persistent user settings.

## Download

For normal installation, download these files from the GitHub **Releases** page:

- `RaviXTerm-v1.0.0-Linux-x86_64-Installer.tar.gz`
- `RaviXTerm-v1.0.0-Linux-x86_64-Installer.tar.gz.sha256`

For portable use, download:

- `RaviXTerm-v1.0.0-Linux-x86_64.AppImage`
- `RaviXTerm-v1.0.0-Linux-x86_64.AppImage.sha256`

## Install

### Recommended: installer archive

Verify the download:

```bash
sha256sum -c RaviXTerm-v1.0.0-Linux-x86_64-Installer.tar.gz.sha256
```

Extract and install:

```bash
tar -xzf RaviXTerm-v1.0.0-Linux-x86_64-Installer.tar.gz
cd RaviXTerm-v1.0.0-Installer
./install.sh
```

After installation, start RaviXTerm from the desktop application menu or run:

```bash
ravixterm
```

The per-user installer places the application under:

```text
~/.local/opt/RaviXTerm/RaviXTerm.AppImage
~/.local/bin/ravixterm
~/.local/share/applications/ravixterm.desktop
~/.local/share/icons/hicolor/256x256/apps/ravixterm.png
```

No system-wide root installation is required by the installer.

## Portable AppImage

Verify the AppImage:

```bash
sha256sum -c RaviXTerm-v1.0.0-Linux-x86_64.AppImage.sha256
```

Run it directly:

```bash
chmod +x RaviXTerm-v1.0.0-Linux-x86_64.AppImage
./RaviXTerm-v1.0.0-Linux-x86_64.AppImage
```

## Uninstall

If you installed RaviXTerm with the installer archive, run the included script:

```bash
./uninstall.sh
```

The uninstaller removes the installed application, launcher, desktop entry, and icon. User settings are intentionally preserved.

## System requirements

- Linux desktop on **x86_64** architecture.
- OpenSSH client (`ssh` and `scp`) for remote-board features.
- A reachable SSH server on remote boards for SSH-based tools.
- `systemd` / `journalctl` on remote targets for the related Service Manager and journal workflows.
- Optional `sshpass` only for workflows that explicitly use saved password-based background SSH authentication; SSH keys or an SSH agent are recommended.

This v1.0.0 release is **x86_64 only**. ARM64/aarch64 requires a separate build.

## Release integrity

Official v1.0.0 release assets include SHA-256 checksum files. Verify downloaded packages before installation.

Known v1.0.0 package checksums from the release build:

```text
014c3ff76525e8447c606437d4ca409f80d2edac57557aa21aa5c425d4ab44d5  RaviXTerm-v1.0.0-Linux-x86_64.AppImage
cd4ec943dafddc06ab674cd41c12a0a7a53e443d22ce865cbb86907433f662b7  RaviXTerm-v1.0.0-Linux-x86_64-Installer.tar.gz
```

## Version

Current public release: **RaviXTerm v1.0.0**

See `CHANGELOG.md` and the GitHub Releases page for release notes.
