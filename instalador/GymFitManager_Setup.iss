#define MyAppName "GymFit Manager"
#define MyAppVersion "1.0"
#define MyAppPublisher "GymFit"
#define MyAppURL "https://github.com/Ignacio2027/DI_T6_7_GymFitManager"
#define MyAppExeName "GymFitManager.exe"
#define MyBase "C:\Users\ignac\OneDrive\Documentos\DI_T11_GymFitManager\instalador"

[Setup]
AppId={{7C3A9E52-4B1D-4F68-9A2E-5D8B0C61F3A7}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
DisableDirPage=no
LicenseFile={#MyBase}\LICENCIA.txt
OutputDir={#MyBase}\Output
OutputBaseFilename=GymFitManager_Setup
SetupIconFile={#MyBase}\gymfit.ico
UninstallDisplayIcon={app}\{#MyAppExeName}
Compression=lzma
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin

[Languages]
Name: "spanish"; MessagesFile: "compiler:Languages\Spanish.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#MyBase}\salida\GymFitManager.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#MyBase}\salida\GymFitManager.jar"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#MyBase}\LICENCIA.txt"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent