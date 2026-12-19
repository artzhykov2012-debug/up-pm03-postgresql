# Проверка операционной системы

winver
systeminfo | Select-String "Windows 11","25H2"
Get-Process | Sort-Object CPU -Descending | Select-Object -First 10 Name,CPU,WorkingSet
whoami /groups
icacls "C:\Program Files\PostgreSQL"