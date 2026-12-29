#ifndef Version
  #define Version "0.0.0"
#endif
#ifndef Arch
  #define Arch "x64"
#endif
#if Arch == "arm64"
  #define ArchAllowed "arm64"
  #define ArtifactSuffix "-arm64"
#else
  #define ArchAllowed "x64compatible"
  #define ArtifactSuffix ""
#endif

#define MyAppName "FlutterUnit"
#define MyAppPublisher "张风捷特烈"
#define MyAppURL "https://github.com/toly1994328/FlutterUnit"
#define MyAppExeName "flutter_unit.exe"
#define ReleaseDir "..\..\build\windows\" + Arch + "\runner\Release"
#define IconFile "..\runner\resources\app_icon.ico"

[Setup]
AppId={{9584E3E3-0109-4936-A60B-EC511A40CF9C}
AppName={#MyAppName}
AppVersion={#Version}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}/issues
AppUpdatesURL={#MyAppURL}/releases
DefaultDirName={autopf}\{#MyAppName}
DisableProgramGroupPage=yes
OutputDir=..\..\build\windows\installer
OutputBaseFilename=FlutterUnit-{#Version}{#ArtifactSuffix}
SetupIconFile={#IconFile}
UninstallDisplayIcon={app}\{#MyAppExeName}
ArchitecturesAllowed={#ArchAllowed}
ArchitecturesInstallIn64BitMode={#ArchAllowed}
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes
RestartApplications=no

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "chinesesimp"; MessagesFile: "{#SourcePath}\languages\ChineseSimplified.isl"

[CustomMessages]
english.AdditionalOptions=Additional options:
english.CreateDesktopIcon=Create a desktop shortcut
chinesesimp.AdditionalOptions=附加选项：
chinesesimp.CreateDesktopIcon=创建桌面快捷方式

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalOptions}"; Flags: unchecked

[Files]
Source: "{#ReleaseDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent

[Code]
function InitializeSetup(): Boolean;
var
  ResultCode: Integer;
begin
  // 覆盖安装前关闭旧版本，避免可执行文件或动态库被占用。
  Exec(
    'cmd.exe',
    '/c taskkill /f /im {#MyAppExeName}',
    '',
    SW_HIDE,
    ewWaitUntilTerminated,
    ResultCode
  );
  Result := True;
end;
