
@echo off
chcp 65001 >nul
color 06
cls

echo.
echo  ██╗       ██████╗   ██████╗  ██╗  ██████╗  ██████╗  ██████╗  █████████╗
echo  ██║      ██╔═══██╗ ██╔════╝  ██║ ██╔════╝ ██╔════╝ ██╔══██╗  ╚══██╔══╝
echo  ██║      ██║   ██║ ██║  ███╗ ██║ ██║      ██║      ███████║     ██║
echo  ██║      ██║   ██║ ██║   ██║ ██║ ██║      ██║      ██╔══██║     ██║
echo  ███████╗ ╚██████╔╝ ╚██████╔╝ ██║ ╚██████╗ ╚██████╗ ██║  ██║     ██║
echo  ╚══════╝  ╚═════╝   ╚═════╝  ╚═╝  ╚═════╝  ╚═════╝ ╚═╝  ╚═╝     ╚═╝

echo.
echo                    /\_/\
echo                   ( o.o )
echo                    ^> ^<
echo.
echo  ==============================================
echo                  LOGIC CAT
echo  ==============================================
echo.

echo [1] Level 1
echo [2] Level 2
echo [3] Level 3
echo [4] Level 4
echo [5] Level 5
echo [6] Level 6
echo [7] Level 7
echo [8] Level 8
echo [9] Level 9

choice /c 123456789 /n /m "Choose (1-9): "

if errorlevel 9 goto level_9
if errorlevel 8 goto level_8
if errorlevel 7 goto level_7
if errorlevel 6 goto level_6
if errorlevel 5 goto level_5
if errorlevel 4 goto level_4
if errorlevel 3 goto level_3
if errorlevel 2 goto level_2
if errorlevel 1 goto level_1

:level_1
start "" "%~dp0Programs\LogicCat\Level1.sb3"
exit

:level_2
start "" "%~dp0Programs\LogicCat\Level2.sb3"
exit

:level_3
start "" "%~dp0Programs\LogicCat\Level3.sb3"
exit

:level_4
start "" "%~dp0Programs\LogicCat\Level4.sb3"
exit

:level_5
start "" "%~dp0Programs\LogicCat\Level5.sb3"
exit

:level_6
start "" "%~dp0Programs\LogicCat\Level6.sb3"
exit

:level_7
start "" "%~dp0Programs\LogicCat\Level7.sb3"
exit

:level_8
start "" "%~dp0Programs\LogicCat\Level8.sb3"
exit

:level_9
start "" "%~dp0Programs\LogicCat\Level9.sb3"
exit
