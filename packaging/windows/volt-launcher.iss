#define AppName "Volt Launcher PC"
#ifndef AppVersion
  #define AppVersion "0.2.0"
#endif

[Setup]
AppId={{A8E5E1D9-8C92-4E63-9C10-CB8A7C9A3D21}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher=Volt Launcher community build
AppPublisherURL=https://github.com/CyroxGamer1233/Volt-launcher-pc
AppSupportURL=https://github.com/CyroxGamer1233/Volt-launcher-pc/issues
DefaultDirName={localappdata}\Programs\Volt Launcher
DefaultGroupName=Volt Launcher
DisableProgramGroupPage=yes
UninstallDisplayName={#AppName}
UninstallDisplayIcon={app}\horizon-launcher.exe
OutputDir=..\..\dist
OutputBaseFilename=Volt-Launcher-Setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=lowest
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
SetupLogging=yes
CloseApplications=no
RestartIfNeededByRun=no

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional shortcuts:"; Flags: unchecked

[Files]
Source: "..\..\dist\App\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\Volt Launcher PC"; Filename: "{app}\horizon-launcher.exe"
Name: "{autodesktop}\Volt Launcher PC"; Filename: "{app}\horizon-launcher.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\horizon-launcher.exe"; Description: "Launch Volt Launcher PC"; Flags: postinstall nowait skipifsilent
