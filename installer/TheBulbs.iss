; Inno Setup script, built by the CI workflow (see .github/workflows/build.yml)
[Setup]
AppId={{A91D47E2-6C35-4B80-9F1A-2E7D0B58C316}
AppName=TheBulbs
AppVersion=0.1.0
AppPublisher=uFx
DefaultDirName={autopf}\TheBulbs
DisableProgramGroupPage=yes
SourceDir=..
OutputDir=installer\Output
OutputBaseFilename=TheBulbs-Setup
Compression=lzma2
SolidCompression=yes
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
PrivilegesRequired=admin

[Types]
Name: "full"; Description: "Full installation"
Name: "custom"; Description: "Custom installation"; Flags: iscustom

[Components]
Name: "vst3"; Description: "VST3 plugin"; Types: full custom; Flags: fixed
Name: "standalone"; Description: "Standalone application"; Types: full

[Files]
Source: "dist\VST3\TheBulbs.vst3\*"; DestDir: "{commoncf64}\VST3\TheBulbs.vst3"; Flags: recursesubdirs createallsubdirs ignoreversion; Components: vst3
Source: "dist\Standalone\TheBulbs.exe"; DestDir: "{app}"; Flags: ignoreversion skipifsourcedoesntexist; Components: standalone

[Icons]
Name: "{autoprograms}\TheBulbs"; Filename: "{app}\TheBulbs.exe"; Components: standalone
