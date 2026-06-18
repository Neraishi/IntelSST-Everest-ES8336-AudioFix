@echo off
chcp 65001 > nul
:: Проверка прав администратора
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [!] Ошибка: Запустите этот файл от имени Администратора!
    pause
    exit /b
)

echo [*] Остановка фонового демона...
taskkill /f /im powershell.exe /fi "WINDOWTITLE eq Sound_Fix_Daemon" >nul 2>&1
:: На всякий случай гасим процессы, запущенные планировщиком без окна
powershell -Command "Stop-Process -Name powershell -Force -ErrorAction SilentlyContinue"

echo [*] Удаление системной задачи...
schtasks /delete /tn "Sound_Fix_Daemon" /f > nul

echo [*] Очистка системных файлов...
if exist "C:\SoundFix" rd /s /q "C:\SoundFix"

echo [+] Удаление завершено! Все следы утилиты стерты.
pause
