@echo off
chcp 65001 >nul
cd /d "%~dp0"
if not exist logs mkdir logs
echo.>> logs\cls_daily_update.log
echo ==== %date% %time% ====>> logs\cls_daily_update.log

set "PYTHON_EXE="
if exist "%LocalAppData%\Programs\Python\Python312\python.exe" set "PYTHON_EXE=%LocalAppData%\Programs\Python\Python312\python.exe"
if not defined PYTHON_EXE if exist "%USERPROFILE%\AppData\Local\Programs\Python\Python312\python.exe" set "PYTHON_EXE=%USERPROFILE%\AppData\Local\Programs\Python\Python312\python.exe"
if not defined PYTHON_EXE if exist "%LocalAppData%\Programs\Python\Python311\python.exe" set "PYTHON_EXE=%LocalAppData%\Programs\Python\Python311\python.exe"
if not defined PYTHON_EXE if exist "%LocalAppData%\Programs\Python\Python310\python.exe" set "PYTHON_EXE=%LocalAppData%\Programs\Python\Python310\python.exe"

if defined PYTHON_EXE (
  echo [runner] "%PYTHON_EXE%">> logs\cls_daily_update.log
  "%PYTHON_EXE%" update_cls_data.py >> logs\cls_daily_update.log 2>&1
) else (
  where py >nul 2>&1
  if not errorlevel 1 (
    echo [runner] py -3>> logs\cls_daily_update.log
    py -3 update_cls_data.py >> logs\cls_daily_update.log 2>&1
  ) else (
    where python >nul 2>&1
    if not errorlevel 1 (
      echo [runner] python>> logs\cls_daily_update.log
      python update_cls_data.py >> logs\cls_daily_update.log 2>&1
    ) else (
      echo [ERROR] Python not found.>> logs\cls_daily_update.log
      echo Python not found. Please install Python or add it to PATH.
      echo See logs\cls_daily_update.log for details.
      echo.
      pause
      exit /b 1
    )
  )
)

set "ERR=%ERRORLEVEL%"
echo.
if "%ERR%"=="0" (
  echo Update finished.
) else (
  echo Update failed with exit code %ERR%.
)
echo.
echo Last log lines:
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-Content -Path 'logs\cls_daily_update.log' -Tail 30 -Encoding UTF8"
echo.
echo See logs\cls_daily_update.log for full details.
pause
exit /b %ERR%
