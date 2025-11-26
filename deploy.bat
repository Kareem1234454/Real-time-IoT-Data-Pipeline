@echo off
echo ========================================================
echo   IoT Dashboard Deployment Helper (Ngrok)
echo ========================================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Python is not installed or not in PATH.
    pause
    exit /b
)

REM Activate virtual environment if it exists
if exist .venv\Scripts\activate (
    echo [INFO] Activating virtual environment...
    call .venv\Scripts\activate
) else (
    echo [WARN] No .venv found. Running with system Python.
)

REM Install pyngrok if not present
echo [INFO] Checking for pyngrok...
pip show pyngrok >nul 2>&1
if %errorlevel% neq 0 (
    echo [INFO] Installing pyngrok...
    pip install pyngrok
)

echo.
echo [INFO] Starting Ngrok tunnel for Streamlit (Port 8501)...
echo [NOTE] If this is your first time, you might need an authtoken.
echo        Sign up at https://dashboard.ngrok.com/get-started/your-authtoken
echo        and run: ngrok config add-authtoken YOUR_TOKEN
echo.
echo [IMPORTANT] The public URL will appear below. Share it with anyone!
echo.

python -c "from pyngrok import ngrok; ngrok.set_auth_token('362FdimmhF7ZuTEWBEAOdUHXSs4_7TMhtw5nhtRUSmtyheZz7'); import time; public_url = ngrok.connect(8501).public_url; print(f'\n[SUCCESS] Your Dashboard is live at: {public_url}\n'); time.sleep(3600)"

echo.
echo [INFO] Tunnel closed.
pause
