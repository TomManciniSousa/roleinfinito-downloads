; Instalador do Rolê Infinito para Windows (Inno Setup 6). Montado pelo GitHub Actions
; (.github/workflows/instalador.yml) a partir do RoleInfinito.exe da release.
#ifndef Versao
  #define Versao "0.0"
#endif

[Setup]
AppId={{8C7E3F52-6B1A-4D7E-9A41-52C0B1E9A7D3}
AppName=Rolê Infinito
AppVersion={#Versao}
AppPublisher=Thomaz Mancini Sousa
AppPublisherURL=https://roleinfinitomobile.com.br
AppSupportURL=https://roleinfinitomobile.com.br
DefaultDirName={autopf}\Role Infinito
DefaultGroupName=Rolê Infinito
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
OutputDir=Saida
OutputBaseFilename=RoleInfinito-Instalador-Windows
SetupIconFile=icone.ico
UninstallDisplayIcon={app}\icone.ico
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Languages]
Name: "pt"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"
Name: "en"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "atalho"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "RoleInfinito.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "icone.ico"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\Rolê Infinito"; Filename: "{app}\RoleInfinito.exe"; IconFilename: "{app}\icone.ico"
Name: "{autodesktop}\Rolê Infinito"; Filename: "{app}\RoleInfinito.exe"; IconFilename: "{app}\icone.ico"; Tasks: atalho

[Run]
Filename: "{app}\RoleInfinito.exe"; Description: "{cm:LaunchProgram,Rolê Infinito}"; Flags: nowait postinstall skipifsilent
