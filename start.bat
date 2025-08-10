@echo off
echo 🚀 Starting Tony + Co Catering Website Preview...
echo ==================================================

REM Check if Python is available
where python3 >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo ✅ Using Python 3 web server
    python3 serve.py
    goto end
)

where python >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo ✅ Using Python web server
    python serve.py
    goto end
)

where docker >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo ✅ Using Docker container
    docker-compose up -d --build
    echo.
    echo 🌐 Website available at: http://localhost:8080
    goto end
)

echo ❌ No suitable web server found.
echo.
echo Please install one of the following:
echo   • Python 3 (recommended): https://python.org
echo   • Docker: https://docker.com
echo.
echo Then run this script again.
pause

:end
