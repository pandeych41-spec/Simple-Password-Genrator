@echo off
setlocal EnableDelayedExpansion
color a

:: CHARACTER SETS
set LOWER=abcdefghijklmnopqrstuvwxyz
set UPPER=ABCDEFGHIJKLMNOPQRSTUVWXYZ
set DIGIT=0123456789
set SPECIAL=!@#$%%^

set ALL=%LOWER%%UPPER%%DIGIT%%SPECIAL%

:: ASK USER
set /p MAX=Enter number of passwords to generate: 
set /p LENGTH=Enter password length (min 4): 

if %LENGTH% LSS 4 (
    echo Password length must be at least 4
    pause
    exit /b
)

:: OUTPUT FILE
set OUTPUT=wordlist.txt
if exist %OUTPUT% del %OUTPUT%

set COUNT=0

:generate
if !COUNT! GEQ %MAX% goto done

:: ---- FORCE RULES ----
set PASS=

set /A r=%RANDOM% %% 26
set PASS=!PASS!!LOWER:~%r%,1!

set /A r=%RANDOM% %% 26
set PASS=!PASS!!UPPER:~%r%,1!

set /A r=%RANDOM% %% 10
set PASS=!PASS!!DIGIT:~%r%,1!

set /A r=%RANDOM% %% 6
set PASS=!PASS!!SPECIAL:~%r%,1!

:: ---- FILL REMAINING RANDOMLY ----
for /L %%i in (5,1,%LENGTH%) do (
    set /A r=%RANDOM% %% 68
    set PASS=!PASS!!ALL:~%r%,1!
)

:: ---- CHECK DUPLICATE ----
findstr /x "!PASS!" %OUTPUT% >nul 2>&1
if !ERRORLEVEL! EQU 0 goto generate

echo !PASS!>>%OUTPUT%
set /A COUNT+=1
goto generate

:done
echo.
echo Done!
echo Generated %MAX% unique random passwords
echo Saved to %OUTPUT%
pause