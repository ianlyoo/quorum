; Quorum Windows installer.
; Payload is the self-contained ZoomCheck.Backend publish output: a single
; executable that hosts the web dashboard and opens the browser on start.
#define MyAppName "Quorum"
#ifndef MyAppVersion
  #define MyAppVersion "0.1.0"
#endif
#define MyAppPublisher "ianlyoo"
#define MyAppExeName "ZoomCheck.Backend.exe"
#define MyAppPackageDir "..\..\dist\windows\package"

#if !FileExists(SourcePath + MyAppPackageDir + "\" + MyAppExeName)
  #error Package payload not found. Run deploy\windows\build-installer.ps1 first.
#endif

[Setup]
AppId={{E7DB342B-E7B4-446B-8D41-29B3847CBAAF}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\ZoomCheck
DefaultGroupName={#MyAppName}
DisableDirPage=yes
DisableProgramGroupPage=yes
DisableReadyPage=yes
OutputDir=..\..\dist\installer
OutputBaseFilename=ZoomCheck-Setup-x64
Compression=lzma
SolidCompression=yes
WizardStyle=modern
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=lowest
UninstallDisplayName={#MyAppName} {#MyAppVersion}
UninstallDisplayIcon={app}\{#MyAppExeName}

[Languages]
Name: "en"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
; Secrets, databases and user data are excluded here as a second line of
; defence; build-installer.ps1 already fails the build if any are present.
Source: "{#MyAppPackageDir}\*"; DestDir: "{app}"; Excludes: "*.db,*.db-shm,*.db-wal,*.sqlite,*.sqlite3,*.env,.env,.env.*,*.pfx,*.p12,*.pem,*.key,*.keystore,*.jks,secrets.json,*.secrets.json,appsettings.Development.json,appsettings.Local.json,appsettings.User.json,*.log,*.xlsx,*.xls,*.csv,data\*,logs\*"; Flags: ignoreversion recursesubdirs createallsubdirs

[InstallDelete]
; Replace the shortcuts created by the previous installer during an upgrade.
Type: files; Name: "{autoprograms}\ZoomCheck.lnk"; Check: FileExists(ExpandConstant('{app}\{#MyAppExeName}'))
Type: files; Name: "{autodesktop}\ZoomCheck.lnk"; Tasks: desktopicon; Check: FileExists(ExpandConstant('{app}\{#MyAppExeName}'))

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
; Interactive installs offer the launch checkbox; silent automatic updates
; relaunch the dashboard without waiting on a checkbox that is not displayed.
Filename: "{app}\{#MyAppExeName}"; Description: "Launch {#MyAppName} dashboard"; Flags: nowait postinstall skipifsilent
Filename: "{app}\{#MyAppExeName}"; Flags: nowait skipifnotsilent

[Code]
procedure CurPageChanged(CurPageID: Integer);
begin
  if (CurPageID = wpSelectTasks) or (CurPageID = wpReady) then
    WizardForm.NextButton.Caption := SetupMessage(msgButtonInstall)
  else if CurPageID = wpFinished then
    WizardForm.NextButton.Caption := SetupMessage(msgButtonFinish);
end;
