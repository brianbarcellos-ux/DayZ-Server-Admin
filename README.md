# DayZ Server Admin

A program for **Windows and Linux** that sets up and runs your own **DayZ server**: on this PC, on another Windows PC in your home, or on a Linux computer or VM. It's made for people who have never run a server before.

![icon](icon/dayz_server_admin_1024.png)

## Download

Get **DayZ Server Admin Setup.exe** from the [Releases](../../releases/latest) page and run it.
Windows may say "Windows protected your PC" because the program is new and not signed: click **More info**, then **Run anyway**.

It installs for your Windows user only (no admin needed) and adds a Start menu entry plus an optional desktop icon.

**Linux:** get **DayZ-Server-Admin-x86_64.AppImage** from the same page, mark it executable (`chmod +x`), and double-click it. It runs on Ubuntu, Mint, Debian, Fedora, Arch, SteamOS and others, both on a gaming PC and on the server computer itself.

## Manual

The **[full manual](MANUAL.md)** explains installing, the first-time setup guide, every tab and button, opening router ports, finding your server in DayZ, and troubleshooting.

## What it does

- **Setup guide** for the first server: where it runs, Steam sign-in, picking a map, opening router ports, and finding the server in DayZ.
- Builds the server with any map (Chernarus, Livonia, Namalsk, Deer Isle and more), its Workshop mods, settings and firewall.
- Start, stop and restart; mod updates; settings editor; logs and health checks; backups with undo.
- Manage a server on another PC or a Linux VM from your gaming PC.
- Optional **AI helper**: runs on your own graphics card (NVIDIA, AMD or Intel, through Ollama) or uses your ChatGPT, Claude or OpenAI account. It can't delete files and never sees passwords.
- **Practice mode** shows what would happen without changing anything.

Passwords are only used to connect and are never saved. Settings are kept in `%USERPROFILE%\.dayz_panel`.

## Build it yourself

**Windows:** you need Python 3.11 or newer. Double-click `build_exe.bat`.
It installs Nuitka, makes `dist\DayZ Server Admin.exe`, then installs Inno Setup (once) and makes `dist\DayZ Server Admin Setup.exe`.

**Linux AppImage:** on any 64-bit Linux with internet, run `bash build_appimage.sh`. It bundles a portable Python with the program and makes `dist/DayZ-Server-Admin-x86_64.AppImage`.

You can also run it without building: `py -3 dayz_server_panel.py` (Windows) or `python3 dayz_server_panel.py` (Linux, needs `pip install paramiko`).

## Files

| File | What it is |
|---|---|
| `dayz_server_panel.py` | The whole program (one file) |
| `build_exe.py`, `build_exe.bat` | Builds the exe and the installer |
| `installer.iss` | Inno Setup script for the Windows installer |
| `build_appimage.sh` | Builds the Linux AppImage |
| `icon/` | Program icon |
| `MANUAL.md`, `docs/images/` | The user manual and its screenshots |
| `README_friend.txt` | Short readme that ships with the program |
