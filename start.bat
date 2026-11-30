@echo off
REM Campus Connect - start the server (use after run.bat was run once)
cd /d "%~dp0"

if not exist ".venv" (
    echo No virtual environment found. Run run.bat first.
    pause
    exit /b 1
)

call .venv\Scripts\activate.bat
echo Starting Campus Connect Flask API on http://127.0.0.1:5000
python app.py
pause
