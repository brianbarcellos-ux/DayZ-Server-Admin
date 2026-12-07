@echo off
rem Builds DayZ Server Admin.exe (friends' edition). Takes 5 to 20 minutes the first time. Log: build_log.txt
cd /d "%~dp0"
echo Building DayZ Server Admin.exe ... this takes a while the first time. Leave this window open.
where py >nul 2>nul
if %errorlevel%==0 (py -3 -u build_exe.py) else (python -u build_exe.py)
echo.
echo Done. Look at the last lines above (BUILD OK or BUILD FAILED).
pause
