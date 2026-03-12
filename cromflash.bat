@echo off
title [ fogos - remake ]
color 05
setlocal enabledelayedexpansion

:: Caminhos principais
set ADB=%BASE%\adb
set CUSTOM=D:\setup\sistemas\custom

:ROMS
color 0b
cls
echo ======= Custom ROMs disponíveis =======
set /a count=0
for /d %%i in ("%CUSTOM%\*") do (
    set /a count+=1
    echo !count! - %%~nxi
)
echo =======================================
set /p escolha=Digite o número da ROM: 

if "%escolha%"=="1" set ROMNAME=crdroid && goto INSTALL
if "%escolha%"=="2" set ROMNAME=evox && goto INSTALL
if "%escolha%"=="3" set ROMNAME=helluva && goto INSTALL
if "%escolha%"=="4" set ROMNAME=lineage && goto INSTALL
if "%escolha%"=="5" set ROMNAME=mist && goto INSTALL
if "%escolha%"=="6" set ROMNAME=pixel && goto INSTALL
if "%escolha%"=="7" set ROMNAME=projectstoke15 && goto INSTALL
if "%escolha%"=="8" set ROMNAME=projectstoke16 && goto INSTALL
if "%escolha%"=="9" set ROMNAME=sakura && goto INSTALL
if "%escolha%"=="10" set ROMNAME=stocklite && goto INSTALL

echo ERRO: Escolha inválida!
pause
goto :ROMS

:INSTALL
echo Instalando ROM %ROMNAME%...

set "ROMPATH=%CUSTOM%\%ROMNAME%"

if not exist "%ROMPATH%" (
    echo ERRO: Pasta %ROMPATH% nao encontrada!
    pause
    goto :ROMS
)

REM Flashes básicos antes do sideload
echo Instalando boot...
    %ADB%\fastboot flash boot %ROMPATH%\boot.img
echo [OK] boot instalado.

echo Instalando dtbo...
    %ADB%\fastboot flash %ROMPATH%\dtbo
echo [OK] boot instalado.


echo Instalando vendor_boot...
    %ADB%\fastboot flash %ROMPATH%\vendor_boot  
echo [OK] vendor_boot instalado.



echo ============================================
echo Agora entre no recovery e selecione "ADB Sideload"
echo Pressione qualquer tecla quando estiver pronto...
echo ============================================
pause

for %%f in ("%ROMPATH%\*.zip")

echo Instalando via sideload: %ZIPFILE%
%ADB%\adb sideload "%ZIPFILE%"

set ROMNAME=0
echo Variavel ROMNAME resetada para %ROMNAME%
pause
goto :ROMS
