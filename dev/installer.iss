#ifndef MyAppVersion
  #define MyAppVersion "0.1.0"
#endif

[Setup]
AppId={{8A5C7E2D-3F4B-4D1A-9E6C-2B7F8A1D5E3C}
AppName=VoiceAssistant
AppVersion={#MyAppVersion}
AppPublisher=VoiceAssistant
DefaultDirName={localappdata}\Programs\VoiceAssistant
DefaultGroupName=VoiceAssistant
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputDir=..\dist
OutputBaseFilename=VoiceAssistant-Setup
Compression=lzma2/fast
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
CloseApplications=yes
UninstallDisplayIcon={app}\VoiceAssistant.exe
LicenseFile=..\LICENSE

[Languages]
Name: "russian"; MessagesFile: "compiler:Languages\Russian.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"
Name: "autostart"; Description: "Запускать при входе в Windows"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "..\dist\VoiceAssistant\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\VoiceAssistant"; Filename: "{app}\VoiceAssistant.exe"
Name: "{autodesktop}\VoiceAssistant"; Filename: "{app}\VoiceAssistant.exe"; Tasks: desktopicon
Name: "{userstartup}\VoiceAssistant"; Filename: "{app}\VoiceAssistant.exe"; Tasks: autostart

[Run]
Filename: "{app}\VoiceAssistant.exe"; Description: "{cm:LaunchProgram,VoiceAssistant}"; Flags: nowait postinstall skipifsilent
