; Inno Setup Installer Script for Gold Jewellery Calculator
; Install Inno Setup from: https://jrsoftware.org/isdl.php
; Then compile this script to create an installer

[Setup]
AppName=Gold Jewellery Calculator
AppVersion=1.0.0
AppPublisher=Your Name
AppPublisherURL=https://yourwebsite.com
AppSupportURL=https://yourwebsite.com/support
AppUpdatesURL=https://yourwebsite.com/updates
DefaultDirName={autopf}\GoldCalculator
DefaultGroupName=Gold Jewellery Calculator
AllowNoIcons=yes
LicenseFile=
OutputDir=installer
OutputBaseFilename=GoldCalculator_Setup
SetupIconFile=windows\runner\resources\app_icon.ico
Compression=lzma
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked
Name: "quicklaunchicon"; Description: "{cm:CreateQuickLaunchIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked; OnlyBelowVersion: 6.1; Check: not IsAdminInstallMode

[Files]
; Copy all files from the Release folder
Source: "build\windows\x64\runner\Release\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
; NOTE: Don't use "Flags: ignoreversion" on any shared system files

[Icons]
Name: "{group}\Gold Jewellery Calculator"; Filename: "{app}\simple_app.exe"
Name: "{group}\{cm:UninstallProgram,Gold Jewellery Calculator}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\Gold Jewellery Calculator"; Filename: "{app}\simple_app.exe"; Tasks: desktopicon
Name: "{userappdata}\Microsoft\Internet Explorer\Quick Launch\Gold Jewellery Calculator"; Filename: "{app}\simple_app.exe"; Tasks: quicklaunchicon

[Run]
Filename: "{app}\simple_app.exe"; Description: "{cm:LaunchProgram,Gold Jewellery Calculator}"; Flags: nowait postinstall skipifsilent

[Code]
function InitializeSetup(): Boolean;
begin
  Result := True;
end;

