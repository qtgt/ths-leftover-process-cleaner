@echo off
chcp 65001 >nul

:: 1. 自动检查并请求管理员权限
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

echo 正在终止同花顺相关后台进程...
echo.

:: 2. 终止 hexinhelper.exe 及其子进程
taskkill /F /T /IM "hexinhelper.exe" 2>nul
if %errorlevel%==0 (
    echo [成功] 已终止 hexinhelper.exe
) else (
    echo [跳过] 未找到运行中的 hexinhelper.exe
)

:: 3. 终止 hxdaemonprocess.exe 及其子进程
taskkill /F /T /IM "hxdaemonprocess.exe" 2>nul
if %errorlevel%==0 (
    echo [成功] 已终止 hxdaemonprocess.exe
) else (
    echo [跳过] 未找到运行中的 hxdaemonprocess.exe
)

echo.
echo 清理完成！2秒后自动关闭窗口...
timeout /t 2 /nobreak >nul
