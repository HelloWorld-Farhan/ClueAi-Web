$ErrorActionPreference = 'Stop'

$Repo = 'HelloWorld-Farhan/ClueAi'
$DownloadUrl = "https://github.com/$Repo/releases/latest/download/ClueAI.exe"
$InstallerPath = Join-Path $env:TEMP 'ClueAI-Setup.exe'

Write-Host 'Downloading latest Clue AI installer...' -ForegroundColor Cyan
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-WebRequest -Uri $DownloadUrl -OutFile $InstallerPath -UseBasicParsing

Write-Host 'Launching Clue AI installer...' -ForegroundColor Green
Start-Process -FilePath $InstallerPath
