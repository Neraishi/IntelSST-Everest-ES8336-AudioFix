@echo off
chcp 65001 > nul
:: Проверка прав администратора
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [!] Ошибка: Запустите этот файл от имени Администратора!
    pause
    exit /b
)

echo [*] Создание системной папки C:\SoundFix...
if not exist "C:\SoundFix" mkdir "C:\SoundFix"

echo [*] Копирование файлов демона...
copy /y "%~dp0sound_daemon.ps1" "C:\SoundFix\sound_daemon.ps1" > nul

echo [*] Регистрация фонового демона в системе через PowerShell...
:: Удаляем старую задачу, если она была
schtasks /delete /tn "Sound_Fix_Daemon" /f >nul 2>&1

:: Создаем чистую задачу Windows 10/11 с наивысшими правами без запросов пароля
powershell -Command "$Action = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument '-WindowStyle Hidden -NoProfile -ExecutionPolicy Bypass -File C:\SoundFix\sound_daemon.ps1'; $Trigger = New-ScheduledTaskTrigger -AtLogOn; $Principal = New-ScheduledTaskPrincipal -UserId 'NT AUTHORITY\SYSTEM' -LogonType ServiceAccount -RunLevel Highest; $Settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries; Register-ScheduledTask -TaskName 'Sound_Fix_Daemon' -Action $Action -Trigger $Trigger -Principal $Principal -Settings $Settings -Force" > nul

echo [*] Запуск демона прямо сейчас...
schtasks /run /tn "Sound_Fix_Daemon" > nul

echo [+] Установка успешно завершена! Демон зарегистрирован под управлением Windows 10/11.
echo [+] Рекомендуется перезагрузить ноутбук для финальной проверки.
pause
