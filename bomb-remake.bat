@echo off
title [ fogos - remake ]
color 05
setlocal enabledelayedexpansion

:: Caminhos principais
set BASE=D:\setup
set ADB=%BASE%\adb
set SYSTEM=%BASE%\sistemas
set KERNELS=%BASE%\kernels
set STOCK14=%SYSTEM%\stock\android14
set STOCK15=%SYSTEM%\stock\android15
set TWRP=%BASE%\twrp
set CUSTOM=D:\setup\sistemas\custom

:main
color 05
cls
echo         menu inicial
echo 

echo 1 -- entrar no menu de stock rom
echo 2 -- entrar no menu de custom rom
echo 3 -- entrar no menu de debloat
echo 4 -- entrar no menu de tweaks
echo 5 -- instalar o twrp 
echo -- mais funcoes em breve --
echo 0 - Sair
echo 

set /p opcao=Escolha uma opcao: 

if "%opcao%"=="1" goto STOCK
if "%opcao%"=="2" goto ROMS
if "%opcao%"=="3" goto DEBLOAT
if "%opcao%"=="4" goto TWEAKS
if "%opcao%"=="5" goto  TWRP 
if "%opcao%"=="0" exit

:STOCK

cls
echo         menu de stock rom 
echo    

echo 1 -- instalar a stock rom android 14
echo 2 -- instalar a stock rom android 15

set /p opcao=Escolha uma opcao: 

if "%opcao%"=="1" goto STOCK14
if "%opcao%"=="2" goto stock15

:STOCK14

color 04

%ADB%\fastboot flash partition %STOCK14%\gpt.bin

%ADB%\fastboot flash bootloader %STOCK14%\bootloader.img

%ADB%\fastboot --disable-verity --disable-verification flash vbmeta %STOCK14%\vbmeta.img

%ADB%\fastboot flash vbmeta_system %STOCK14%\vbmeta_system.img

%ADB%\fastboot flash radio %STOCK14%\radio.img

%ADB%\fastboot flash bluetooth %STOCK14%\BTFM.bin

%ADB%\fastboot flash dsp %STOCK14%\dspso.bin

%ADB%\fastboot flash logo %STOCK14%\logo.bin

%ADB%\fastboot flash boot %STOCK14%\boot.img

%ADB%\fastboot flash vendor_boot %STOCK14%\vendor_boot.img

%ADB%\fastboot flash dtbo %STOCK14%\dtbo.img

%ADB%\fastboot flash super %STOCK14%\super.img_sparsechunk.0

%ADB%\fastboot flash super %STOCK14%\super.img_sparsechunk.1

%ADB%\fastboot flash super %STOCK14%\super.img_sparsechunk.2

%ADB%\fastboot flash super %STOCK14%\super.img_sparsechunk.3

%ADB%\fastboot flash super %STOCK14%\super.img_sparsechunk.4

%ADB%\fastboot flash super %STOCK14%\super.img_sparsechunk.5

%ADB%\fastboot flash super %STOCK14%\super.img_sparsechunk.6

%ADB%\fastboot flash super %STOCK14%\super.img_sparsechunk.7

%ADB%\fastboot flash super %STOCK14%\super.img_sparsechunk.8

%ADB%\fastboot flash super %STOCK14%\super.img_sparsechunk.9

%ADB%\fastboot flash super %STOCK14%\super.img_sparsechunk.10

%ADB%\fastboot flash super %STOCK14%\super.img_sparsechunk.11

%ADB%\fastboot erase debug_token

%ADB%\fastboot erase carrier

%ADB%\fastboot erase userdata

%ADB%\fastboot erase metadata

%ADB%\fastboot erase ddr

%ADB%\fastboot oem fb_mode_clear

%ADB%\fastboot oem config unset console

%ADB%\fastboot oem config unset cmdl

%ADB%\fastboot reboot

echo instalçao concluida

pause

goto :main

:STOCK15

color 04

%ADB%\fastboot flash partition %STOCK15%\gpt.bin

%ADB%\fastboot flash bootloader %STOCK15%\bootloader.img

%ADB%\fastboot --disable-verity --disable-verification flash vbmeta %STOCK15%\vbmeta.img

%ADB%\fastboot flash vbmeta_system %STOCK15%\vbmeta_system.img

%ADB%\fastboot flash radio %STOCK15%\radio.img

%ADB%\fastboot flash bluetooth %STOCK15%\BTFM.bin

%ADB%\fastboot flash dsp %STOCK15%\dspso.bin

%ADB%\fastboot flash logo %STOCK15%\logo.bin

%ADB%\fastboot flash boot %STOCK15%\boot.img

%ADB%\fastboot flash vendor_boot %STOCK15%\vendor_boot.img

%ADB%\fastboot flash dtbo %STOCK15%\dtbo.img

%ADB%\fastboot flash super %STOCK15%\super.img_sparsechunk.0

%ADB%\fastboot flash super %STOCK15%\super.img_sparsechunk.1

%ADB%\fastboot flash super %STOCK15%\super.img_sparsechunk.2

%ADB%\fastboot flash super %STOCK15%\super.img_sparsechunk.3

%ADB%\fastboot flash super %STOCK15%\super.img_sparsechunk.4

%ADB%\fastboot flash super %STOCK15%\super.img_sparsechunk.5

%ADB%\fastboot flash super %STOCK15%\super.img_sparsechunk.6

%ADB%\fastboot flash super %STOCK15%\super.img_sparsechunk.7

%ADB%\fastboot flash super %STOCK15%\super.img_sparsechunk.8

%ADB%\fastboot flash super %STOCK15%\super.img_sparsechunk.9

%ADB%\fastboot flash super %STOCK15%\super.img_sparsechunk.10

%ADB%\fastboot erase debug_token

%ADB%\fastboot erase carrier

%ADB%\fastboot erase userdata

%ADB%\fastboot erase metadata

%ADB%\fastboot erase ddr

%ADB%\fastboot oem fb_mode_clear

%ADB%\fastboot oem config unset console

%ADB%\fastboot oem config unset cmdl

%ADB%\fastboot reboot

echo instalçao concluida

pause

%ADB%\fastboot boot %TWRP%\twrp.img

goto :main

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
goto :main

:INSTALL
echo Instalando ROM %ROMNAME%...

set "ROMPATH=%CUSTOM%\%ROMNAME%"

if not exist "%ROMPATH%" (
    echo ERRO: Pasta %ROMPATH% nao encontrada!
    pause
    goto :main
)

REM Flashes básicos antes do sideload
echo Instalando boot...
%ADB%\fastboot flash boot "%ROMPATH%\boot.img" 
echo [OK] boot instalado.

echo Instalando dtbo...
for %%f in ("%ROMPATH%\dtbo*.img") do (
    %ADB%\fastboot flash dtbo "%%f" 
    echo [OK] %%~nxf instalado.
)

echo Instalando vendor_boot...
for %%f in ("%ROMPATH%\vendor_boot*.img") do (
    %ADB%\fastboot flash vendor_boot "%%f" 
    echo [OK] %%~nxf instalado.
)


echo ============================================
echo Agora entre no recovery e selecione "ADB Sideload"
echo Pressione qualquer tecla quando estiver pronto...
echo ============================================
pause

REM Procura automaticamente um .zip dentro da pasta da ROM
set "ZIPFILE="
for %%f in ("%ROMPATH%\*.zip") do (
    set "ZIPFILE=%%f"
)

if "%ZIPFILE%"=="" (
    echo ERRO: Nenhum arquivo .zip encontrado em %ROMPATH%
    pause
    goto :main
)

echo Instalando via sideload: %ZIPFILE%
%ADB%\adb sideload "%ZIPFILE%"

REM Resetar ROMNAME
set ROMNAME=0
echo Variavel ROMNAME resetada para %ROMNAME%
pause
goto :main
