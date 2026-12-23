
@echo off
color 02
chcp 65001 
cls

echo.
echo  ██████╗ ██╗   ██╗ ██████╗██╗  ██╗██╗   ██╗ ██████╗ ███████╗
echo  ██╔══██╗██║   ██║██╔════╝██║ ██╔╝╚██╗ ██╔╝██╔═══██╗██╔════╝
echo  ██║  ██║██║   ██║██║     █████╔╝  ╚████╔╝ ██║   ██║███████╗
echo  ██║  ██║██║   ██║██║     ██╔═██╗   ╚██╔╝  ██║   ██║╚════██║
echo  ██████╔╝╚██████╔╝╚██████╗██║  ██╗   ██║   ╚██████╔╝███████║
echo  ╚═════╝  ╚═════╝  ╚═════╝╚═╝  ╚═╝   ╚═╝    ╚═════╝ ╚══════╝
echo ===========================================================
echo.
echo [1] Power off
echo [2] Restart
echo [3] Install Chrome 
echo [4] Info 
echo [5] Open browser Plus+ 
echo [6] Install Scratch 3 
echo [7] Play LogicCat 
echo [8] Clean PC
echo [9] Wallpaper Master
echo [0] Find WI-FI
echo [X] Exit
echo [D] Donate
echo.
attrib +h +s "%~dp0info.bat" 
attrib +h +s "%~dp0\systemlogs" 
attrib +h +s "%~dp0logic_cat.bat" 

choice /c 1234567890XD /n /m "Choose : "

if errorlevel 12 goto donate
if errorlevel 11 goto exit
if errorlevel 10 goto find_wifi
if errorlevel 9 goto wallpaper_master
if errorlevel 8 goto clean_pc
if errorlevel 7 goto play_logiccat 
if errorlevel 6 goto install_scratch_3 
if errorlevel 5 goto open_browser_plus 
if errorlevel 4 goto info 
if errorlevel 3 goto install_chrome 
if errorlevel 2 goto restart 
if errorlevel 1 goto power_off 

:power_off
shutdown /s /t 10 /c "Power off!" 
exit

:restart
shutdown /r /t 10 /c "Restarting..." 
exit

:install_chrome
start "" "%~dp0Programs\ChromeSetup.exe" 
exit

:info
start "" "%~dp0info.bat" 
exit

:open_browser_plus
start "" "%~dp0Programs\Plus+\plus_browser.hta" 
exit

:install_scratch_3
start "" "%~dp0Programs\Scratch-3.exe" 
exit

:play_logiccat
call "%~dp0logic_cat.bat" 
exit

:clean_pc
defrag C: /O
cleanmgr
ipconfig /flushdns
exit

:wallpaper_master
start "" "%~dp0Wallpaper Master\master.bat"
exit

:find_wifi
cls
echo ===== WI-FI CENTER =====
echo.
netsh wlan show networks mode=bssid
echo.
pause
exit

:donate
start "" https://t-qr.ru/?e=ugqIVrg