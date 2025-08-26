@echo off
set "source = %USERPROFILE%\Documents"

set /p "dest = Enter backup destination: "

if not exist "%dest%" mkdir "%dest%"

robocopy "%source%" "%dest%" /S /XF *.lnk /XD "%source%\Onedrive" ^ /R:1 /W:1 /COPYALL /V /ETA /LOG:"%dest%\backup.log"

echo Backup completed to: %dest%
pause