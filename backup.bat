@echo off

net session >nul 2>&1
if %errorLevel% neq 0 (
	echo Requesting administrator privileges...
	powershell -Command "Start-Process '%~f0' -Verb runAs"
	exit /b
)

set "source = %USERPROFILE%\Documents"

set /p "dest = Enter backup destination: "

set "dest=%dest%\backup"

if not exist "%dest%" mkdir "%dest%"

robocopy "%source%" "%dest%" /S /XF *.lnk /XD "%source%\Onedrive" ^ /R:1 /W:1 /COPYALL /V /ETA /LOG:"%dest%\backup_%date:~-4,2%%date:~7,2%.log"

echo Backup completed to: %dest%

pause
