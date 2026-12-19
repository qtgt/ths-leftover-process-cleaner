@echo off
chcp 65001 >nul

:: ==========================================
:: 1. 自动提权（提前获取管理员权限，避免退出清理时弹窗打断）
:: ==========================================
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -WindowStyle Hidden -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

:: ==========================================
:: 2. 隐藏当前脚本自身的黑框，转入后台静默跟踪
:: ==========================================
if "%~1" neq "hidden" (
    powershell -WindowStyle Hidden -Command "Start-Process -WindowStyle Hidden '%~f0' -ArgumentList 'hidden'"
    exit /b
)

:: ==========================================
:: 3. 启动同花顺主程序（若未运行则启动，若已运行则直接进入监控）
:: ==========================================
set "APP_DIR=C:\同花顺软件\同花顺"
set "MAIN_EXE=hexin.exe"

tasklist /FI "IMAGENAME eq %MAIN_EXE%" 2>nul | find /I "%MAIN_EXE%" >nul
if %errorlevel% neq 0 (
    start "" /D "%APP_DIR%" "%APP_DIR%\%MAIN_EXE%"
    :: 等待 5 秒确保主程序进程已成功拉起
    timeout /t 5 /nobreak >nul
)

:: ==========================================
:: 4. 后台低占用轮询：每 3 秒检查一次主程序是否还在运行
:: ==========================================
:watch_loop
timeout /t 3 /nobreak >nul
tasklist /FI "IMAGENAME eq %MAIN_EXE%" 2>nul | find /I "%MAIN_EXE%" >nul
if %errorlevel%==0 (
    goto watch_loop
)

:: ==========================================
:: 5. 主程序已关闭：延迟 2 秒等软件自身收尾后，强制清理残留后台
:: ==========================================
timeout /t 2 /nobreak >nul
taskkill /F /T /IM "hexinhelper.exe" >nul 2>&1
taskkill /F /T /IM "hxdaemonprocess.exe" >nul 2>&1

exit /b
