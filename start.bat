@echo off
cd /d "%~dp0"
py -3 --version >nul 2>&1 && (py -3 serve.py & goto end)
python --version >nul 2>&1 && (python serve.py & goto end)
echo Python was not found. Open README.md and follow "If Python is missing".
:end
pause
