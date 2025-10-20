@echo off
chcp 65001 > nul
title /Zen HWID Checker
color 0F

:menu
cls
echo.
echo     ██╗███████╗███████╗███╗   ██╗     ██████╗██╗  ██╗███████╗ ██████╗██╗  ██╗███████╗██████╗ 
echo    ██╔╝╚══███╔╝██╔════╝████╗  ██║    ██╔════╝██║  ██║██╔════╝██╔════╝██║ ██╔╝██╔════╝██╔══██╗
echo   ██╔╝   ███╔╝ █████╗  ██╔██╗ ██║    ██║     ███████║█████╗  ██║     █████╔╝ █████╗  ██████╔╝
echo  ██╔╝   ███╔╝  ██╔══╝  ██║╚██╗██║    ██║     ██╔══██║██╔══╝  ██║     ██╔═██╗ ██╔══╝  ██╔══██╗
echo ██╔╝   ███████╗███████╗██║ ╚████║    ╚██████╗██║  ██║███████╗╚██████╗██║  ██╗███████╗██║  ██║
echo ╚═╝    ╚══════╝╚══════╝╚═╝  ╚═══╝     ╚═════╝╚═╝  ╚═╝╚══════╝ ╚═════╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝
echo.
echo ================================
echo         /Zen HWID Checker
echo ================================
echo [1] Check Serials
echo [2] Log Out
echo ================================
set /p choice=Select an option (1 or 2): 

if "%choice%"=="1" goto check_serials
if "%choice%"=="2" goto logout
goto menu

:check_serials
cls
echo *** HARDWARE SERIALS ***
echo.

echo DISK DRIVE:
wmic diskdrive get model, serialnumber
echo.

echo CPU:
wmic cpu get name, processorid
echo.

echo BIOS:
wmic bios get serialnumber, smbiosbiosversion
echo.

echo MOTHERBOARD:
wmic baseboard get product, manufacturer, serialnumber
echo.

echo RAM:
wmic memorychip get capacity, devicelocator, manufacturer, partnumber, serialnumber
echo.

echo GPU (Graphics Card):
wmic path win32_videocontroller get name, pnpdeviceid
echo.

echo NETWORK ADAPTERS:
wmic nic where "netenabled='true'" get name, macaddress
echo.

echo MAC ADDRESS (getmac command):
getmac
echo.

echo smBIOS UUID:
wmic path win32_computersystemproduct get uuid
echo.

echo SYSTEM INFO:
wmic computersystem get manufacturer, model
echo.

echo OS INFO:
wmic os get caption, version, serialnumber
echo.

echo MONITOR:
wmic desktopmonitor get name, deviceid
echo.

echo BATTERY (if available):
wmic battery get name, status, deviceid
echo.

echo CHASSIS TYPE:
wmic systemenclosure get chassistypes
echo.

echo Press any key to return to the menu...
pause > nul
goto menu

:logout
echo Logging out...
timeout /t 2 > nul
exit
