@echo off
echo ========================================================
echo   Ngrok Setup Helper
echo ========================================================
echo.
echo It looks like you need to configure your Ngrok Authtoken.
echo.
echo 1. Go to: https://dashboard.ngrok.com/get-started/your-authtoken
echo 2. Login or Sign up (it's free).
echo 3. Copy your Authtoken (it starts with "2...").
echo.
set /p TOKEN="Paste your Authtoken here: 362FdimmhF7ZuTEWBEAOdUHXSs4_7TMhtw5nhtRUSmtyheZz7"

if "%TOKEN%"=="" (
    echo [ERROR] No token entered. Exiting.
    pause
    exit /b
)

echo.
echo [INFO] Configuring Ngrok...
python -c "import sys, os; from pyngrok import ngrok, conf; ngrok.set_auth_token('%TOKEN%'); print('Success!')"

if %errorlevel% neq 0 (
    echo [ERROR] Failed to set token. Ensure python/pyngrok is installed.
) else (
    echo [SUCCESS] Token saved! You can now run deploy.bat.
)
pause
