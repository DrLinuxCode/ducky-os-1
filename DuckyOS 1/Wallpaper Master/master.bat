
@echo off
chcp 65001 >nul
color 0A
title DUCKYOS WALLPAPER SELECTOR
mode con: cols=65 lines=25

:menu
cls
echo.
echo  =========================================
echo          DUCKYOS WALLPAPER CENTER
echo  =========================================
echo.
echo       [1] Standard
echo       [2] Dark
echo       [3] Dark Waves
echo       [4] North
echo       [5] Sea
echo.
echo  =========================================
echo.

choice /c 12345 /n /m " SELECT WALLPAPER: "

if errorlevel 5 set "FILE=sea.png"&goto apply
if errorlevel 4 set "FILE=north.png"&goto apply
if errorlevel 3 set "FILE=dark_waves.png"&goto apply
if errorlevel 2 set "FILE=dark.png"&goto apply
if errorlevel 1 set "FILE=standart.png"&goto apply

:apply
set "WALLPAPER=%~dp0%FILE%"

if not exist "%WALLPAPER%" (
    echo.
    echo ERROR: FILE NOT FOUND!
    echo %WALLPAPER%
    pause
    goto menu
)

echo.
echo Applying wallpaper...

powershell -NoProfile -ExecutionPolicy Bypass -Command "$p='%WALLPAPER%'; Set-ItemProperty -Path 'HKCU:\Control Panel\Desktop' -Name Wallpaper -Value $p; Add-Type '[DllImport(\"user32.dll\", SetLastError=true)] public static extern bool SystemParametersInfo(int a,int b,string c,int d);' -Name WallpaperAPI -Namespace Win; [Win.WallpaperAPI]::SystemParametersInfo(20,0,$p,3) | Out-Null"

if errorlevel 1 (
    echo.
    echo ERROR APPLYING WALLPAPER!
    pause
    goto menu
)

echo.
echo WALLPAPER APPLIED!
pause
goto menu
