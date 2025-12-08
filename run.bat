@echo off
cls

REM --- 1. First Picture ---
REM Runs tes.com. It will wait for you to press a key.
tes.com

REM --- 2. Second Picture ---
REM After you press a key in the first one, this runs immediately.
tes2.com

REM --- 3. The Game ---
REM After the second picture closes, the game starts.
REM (If your game is .exe, change p2.com to p2.exe below)
p2.com

REM --- End ---
echo.
echo Thanks for playing!
pause