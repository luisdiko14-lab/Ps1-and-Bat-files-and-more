@echo off
REM countdown_with_sound_alarm.bat
setlocal enabledelayedexpansion

set /p "SEC=Enter countdown seconds: "

:loop
if %SEC% LEQ 0 goto alarm
echo Remaining: %SEC%s
set /a SEC-=1
timeout /t 1 >nul
goto loop

:alarm
echo Time is up!
for /l %%i in (1,1,5) do (
    powershell -NoProfile -Command "[console]::beep(1000,300)"
)

pause
endlocal
