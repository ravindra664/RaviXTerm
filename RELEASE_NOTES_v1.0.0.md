# RaviXTerm v1.0.0 — Linux x86_64

This is the first public Linux x86_64 release of RaviXTerm.

## Recommended download

Use `RaviXTerm-v1.0.0-Linux-x86_64-Installer.tar.gz` for a normal per-user installation with an Applications-menu entry and `ravixterm` launcher.

Use `RaviXTerm-v1.0.0-Linux-x86_64.AppImage` for portable execution without installation.

## Main capabilities

- Real PTY terminal with tabs and split panes.
- SSH and board-management workflows.
- Remote file operations and remote file editing.
- Service Manager with service and log actions.
- Quick Deploy workflow for remote application deployment.
- Developer diagnostics including process, network, log, command, and serial tools.
- Target-aware Safety Guard for destructive managed commands.
- Responsive Qt desktop interface.

## Release assets

- `RaviXTerm-v1.0.0-Linux-x86_64.AppImage`
- `RaviXTerm-v1.0.0-Linux-x86_64.AppImage.sha256`
- `RaviXTerm-v1.0.0-Linux-x86_64-Installer.tar.gz`
- `RaviXTerm-v1.0.0-Linux-x86_64-Installer.tar.gz.sha256`

## Install

```bash
sha256sum -c RaviXTerm-v1.0.0-Linux-x86_64-Installer.tar.gz.sha256
tar -xzf RaviXTerm-v1.0.0-Linux-x86_64-Installer.tar.gz
cd RaviXTerm-v1.0.0-Installer
./install.sh
```

Then launch from the Applications menu or run:

```bash
ravixterm
```

## Portable

```bash
sha256sum -c RaviXTerm-v1.0.0-Linux-x86_64.AppImage.sha256
chmod +x RaviXTerm-v1.0.0-Linux-x86_64.AppImage
./RaviXTerm-v1.0.0-Linux-x86_64.AppImage
```

## Architecture

This release is built for **Linux x86_64**. ARM64/aarch64 requires a separate build.
