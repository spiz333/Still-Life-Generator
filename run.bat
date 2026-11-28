@echo off
setlocal
cd /d "%~dp0"

if not exist "outputs" mkdir "outputs"

rem Keep the AI model in this project's .huggingface folder
set "HF_HOME=%~dp0.huggingface"

set "PY="
set "PYARGS="

if exist "%~dp0.venv\Scripts\python.exe" (
    set "PY=%~dp0.venv\Scripts\python.exe"
    goto :python_found
)

where py >nul 2>nul
if %errorlevel%==0 (
    set "PY=py"
    set "PYARGS=-3"
    goto :python_found
)

for /f "delims=" %%i in ('where python 2^>nul') do (
    echo "%%i" | findstr /i "WindowsApps" >nul
    if errorlevel 1 (
        set "PY=%%i"
        goto :python_found
    )
)

:python_found
if not defined PY (
    echo [ERROR] Python not found. Install Python 3.10+ from https://python.org
    pause
    exit /b 1
)

if not exist "%~dp0still_life_gui.py" (
    echo [ERROR] File still_life_gui.py not found in project folder.
    pause
    exit /b 1
)

echo Checking dependencies...
"%PY%" %PYARGS% -c "import diffusers, torch, PIL, tkinter"
if errorlevel 1 (
    echo.
    echo [ERROR] Dependencies are missing or failed to load.
    echo Run install_windows.bat first, then try again.
    echo.
    pause
    exit /b 1
)

echo Starting application...
"%PY%" %PYARGS% "%~dp0still_life_gui.py"
if errorlevel 1 (
    echo.
    echo Application exited with an error.
    pause
)
