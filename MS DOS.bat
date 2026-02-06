@echo off
:menu
date /t
echo.
echo Computer: %computername%   -  User:%username%
echo ==== Creator clickMODE94 ====
echo.
echo.
echo ==== View Wi-Fi password ====
echo * 1. View Wi-Fi password ====
echo ==================================
echo.
echo.
echo.
echo ==== Open useful programs ====
echo * 2. Open Google Chrome
echo * 3. Open Winrar
echo * 4. Open Windows MMC
echo * 5. Open Windows File Explorer
echo * 6. Clear Temporary Files
echo * 7. Close MS-DOS

set /p opcao= Choose the number of the desired option
echo.
echo
if %opcao% equ 1 goto opcao01
if %opcao% equ 2 goto opcao02
if %opcao% equ 3 goto opcao03
if %opcao% equ 4 goto opcao04
if %opcao% equ 5 goto opcao05
if %opcao% equ 6 goto opcao06
if %opcao% equ 7 goto opcao07

:opcao01
cls
echo ====================
echo ==== Password Wifi ====
echo ====================
netsh wlan show profiles
echo ====================
echo Write the name of the Network:
set /p a=
netsh wlan show profiles name=%a% key=clear
pause
cls
goto menu

:opcao02
cls
echo ==== Open Google Chrome ====
start Chrome
pause
cls
goto menu

:opcao03
cls
echo ==== Open Winrar ====
start Winrar
pause
cls
goto menu

:opcao04
cls
echo ==== Open Windows MMC ====
start mmc
pause
cls
goto menu

:opcao05
cls
echo ==== Open Windows File Explorer ====
start Explorer
pause
cls
goto menu

:opcao06
cls
echo ==== Clear Temporary Files ====
del q/f/s %temp%\*
pause
cls
goto menu

:opcao07
cls
echo ==== Close MS-DOS ====
exit
pause
cls
