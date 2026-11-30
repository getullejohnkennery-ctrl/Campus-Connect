@echo off
REM Campus Connect - one click local setup and run (Windows)
cd /d "%~dp0"

echo ============================================
echo  Campus Connect - Flask backend
echo ============================================

if not exist ".venv" (
    echo Creating virtual environment...
    python -m venv .venv
)

echo Activating virtual environment...
call .venv\Scripts\activate.bat

echo Installing requirements...
python -m pip install --upgrade pip
python -m pip install -r requirements.txt

echo.
echo Starting the API at http://127.0.0.1:5000/api
echo Press CTRL+C to stop the server.
echo.
python app.py

pause
