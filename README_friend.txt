DayZ Server Admin (test version)
================================

INSTALL (recommended)
1. Run "DayZ-Server-Admin-Setup.exe".
   Windows may say "Windows protected your PC" because the program is new
   and not signed: click "More info", then "Run anyway".
2. Click through the setup. It installs for your Windows user only (no admin
   needed), adds "DayZ Server Admin" to the Start menu and, if you tick it,
   an icon on the desktop. Uninstall it any time from Settings, Apps.

NO INSTALL (the zip)
1. Unzip it anywhere and double-click "DayZ Server Admin.exe".

LINUX (the AppImage)
1. Download "DayZ-Server-Admin-x86_64.AppImage".
2. Right-click it, Properties, Permissions, tick "Allow executing file as program"
   (or in a terminal: chmod +x DayZ-Server-Admin-x86_64.AppImage).
3. Double-click it, or run ./DayZ-Server-Admin-x86_64.AppImage in a terminal.
   If it does not start, install FUSE once (Ubuntu 24.04: sudo apt install libfuse2t64,
   older Ubuntu/Mint: sudo apt install libfuse2), or start it with
   ./DayZ-Server-Admin-x86_64.AppImage --appimage-extract-and-run
It works on a Linux gaming PC and on the Linux server computer itself ("This PC").

USING IT
A black window (terminal) opens (leave it open), then the panel opens in its own window.
Closing the black window closes the panel.
On Linux the panel window opens in Chrome, Chromium, Edge or Brave if one is installed,
otherwise in your normal browser.

The first time, a Setup guide opens and walks you through everything:
 - where your server runs: this PC, another Windows PC in your house, or a
   Linux computer or VM (including how to make a Linux VM),
 - signing in to Steam (needs an account that owns DayZ),
 - building the server and picking the map,
 - opening the ports in your router so friends can join,
 - finding your server in the DayZ launcher.
You can open the guide again any time: Home, "Open the setup guide", or the Help tab.
The full manual (every tab and button explained):
https://github.com/brianbarcellos-ux/DayZ-Server-Admin/blob/main/MANUAL.md

Settings are kept in your user folder, in .dayz_panel (uninstalling keeps them).
On Linux that is ~/.dayz_panel.
