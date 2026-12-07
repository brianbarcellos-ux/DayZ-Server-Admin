; DayZ Server Admin installer (Inno Setup 7). Built by build_exe.py after the exe.
#define AppName "DayZ Server Admin"
#ifndef AppVer
  #define AppVer "1.0.0"
#endif

[Setup]
AppId={{8C5E2F4A-3B7D-4E19-9A61-2D0F7C3B5E84}
AppName={#AppName}
AppVersion={#AppVer}
AppVerName={#AppName} {#AppVer}
AppPublisher={#AppName}
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
OutputDir=dist
OutputBaseFilename=DayZ Server Admin Setup
SetupIconFile=icon\dayz_server_admin.ico
UninstallDisplayIcon={app}\DayZ Server Admin.exe
UninstallDisplayName={#AppName}
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
CloseApplications=yes

[Tasks]
Name: "desktopicon"; Description: "Put an icon on the desktop"; GroupDescription: "Icons:"

[Files]
Source: "dist\DayZ Server Admin.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "README_friend.txt"; DestDir: "{app}"; DestName: "README.txt"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\{#AppName}"; Filename: "{app}\DayZ Server Admin.exe"; IconFilename: "{app}\DayZ Server Admin.exe"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\DayZ Server Admin.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\DayZ Server Admin.exe"; Description: "Start {#AppName} now"; Flags: nowait postinstall skipifsilent

; Settings in %USERPROFILE%\.dayz_panel (servers, AI helper) are kept on uninstall, so a reinstall finds them again.
