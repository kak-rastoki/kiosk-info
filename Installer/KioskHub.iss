#define MyAppName "TKHiS KioskHub"
#define MyAppVersion "1.1.1.1"
#define MyAppPublisher "PRO100BYTE Team"
#define MyPublisherURL "https://pro100byte.ru"
#define MyAppURL "https://tehnikum19.ru/terminal"
#define MyAppExeName "KioskLauncher.exe"
#define MyAppCopyright "Copyright (C) 2024 PRO100BYTE Team"
#define public Dependency_Path_NetCoreCheck "dependencies\"
#define public Dependency_Path_DirectX "dependencies\"

#include "CodeDependencies.iss"

[Setup]
; NOTE: The value of AppId uniquely identifies this application. Do not use the same AppId value in installers for other applications.
; (To generate a new GUID, click Tools | Generate GUID inside the IDE.)
AppId={{B1328753-DB88-4B6A-BE56-0176693EF8DC}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
;AppVerName={#MyAppName} {#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyPublisherURL}
AppSupportURL={#MyPublisherURL}
AppUpdatesURL={#MyAppURL}
DefaultDirName=C:\KioskHub
DisableDirPage=yes
DisableProgramGroupPage=yes
LicenseFile=C:\Users\TheDayG0ne\Documents\GitHub\PRO100BYTE\TKHiS-KioskHub\Installer\LICENSE.txt
InfoBeforeFile=C:\Users\TheDayG0ne\Documents\GitHub\PRO100BYTE\TKHiS-KioskHub\Installer\README.txt
; Uncomment the following line to run in non administrative install mode (install for current user only.)
;PrivilegesRequired=lowest
OutputDir=C:\Users\TheDayG0ne\Documents\GitHub\PRO100BYTE\TKHiS-KioskHub\bin\Installer\Release
OutputBaseFilename=TKHiS-KioskHub_Release-setup
SetupIconFile=C:\Users\TheDayG0ne\Documents\GitHub\PRO100BYTE\TKHiS-KioskHub\Installer\icon.ico
Compression=lzma2/ultra64
InternalCompressLevel=ultra
SolidCompression=yes
WizardStyle=modern
VersionInfoVersion=1.1.1.1
DirExistsWarning=yes
AlwaysShowDirOnReadyPage=yes

[Languages]
Name: "russian"; MessagesFile: "compiler:Languages\Russian.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "C:\Users\TheDayG0ne\Documents\GitHub\PRO100BYTE\TKHiS-KioskHub\bin\Release\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion
Source: "C:\Users\TheDayG0ne\Documents\GitHub\PRO100BYTE\TKHiS-KioskHub\bin\Release\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
; NOTE: Don't use "Flags: ignoreversion" on any shared system files

[Icons]
Name: "{autoprograms}\TKHiS KioskHub"; Filename: "{app}\KioskLauncher.exe"; Comment: "Launch KioskHub"; IconFilename: "{app}\KioskLauncher.exe"
Name: "{autodesktop}\TKHiS KioskHub"; Filename: "{app}\KioskLauncher.exe"; Comment: "Launch KioskHub"; IconFilename: "{app}\KioskLauncher.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent

[Code]
function InitializeSetup: Boolean;
begin
  // comment out functions to disable installing them
  Dependency_AddDotNet35;

#ifdef Dependency_Path_NetCoreCheck
  Dependency_ForceX86 := True;
  Dependency_AddNetCore31;
  Dependency_AddNetCore31Asp;
  Dependency_AddNetCore31Desktop;
  Dependency_AddDotNet50;
  Dependency_AddDotNet50Asp;
  Dependency_AddDotNet50Desktop;
  Dependency_AddDotNet60;
  Dependency_AddDotNet60Asp;
  Dependency_AddDotNet60Desktop;
  Dependency_AddDotNet70;
  Dependency_AddDotNet70Asp;
  Dependency_AddDotNet70Desktop;
  Dependency_AddDotNet80;
  Dependency_AddDotNet80Asp;
  Dependency_AddDotNet80Desktop;
  Dependency_ForceX86 := False;
#endif

  Dependency_ForceX86 := True;
  Dependency_AddVC2005;
  Dependency_AddVC2008;
  Dependency_AddVC2010;
  Dependency_AddVC2012;
  Dependency_AddVC2013;
  Dependency_AddVC2015To2022;
  Dependency_ForceX86 := False;

  Dependency_AddDirectX;

  Result := True;
end;