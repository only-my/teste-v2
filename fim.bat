@echo off
set BASE=D:\setup\
set ADB=%BASE%\adb\


echo o caminho facil nem sempre e o melhor..
timeout /t 2 /nobreak >nul
echo o root e bom mas tem suas desventagens..
timeout /t 2 /nobreak >nul
echo infelizmente a sua historia com o root e custom rom chegou ao fim..
timeout /t 2 /nobreak >nul
echo agora avera uma nova que ira ajudar mais passoas ou nao
timeout /t 2 /nobreak >nul
echo isso tudo depende de voce..
timeout /t 2 /nobreak >nul

echo assim que voce apertar o enter a sua historia sera reescrita..
timeout /t 2 /nobreak >nul

cls

timeout /t 1 /nobreak >nul

echo faca valer a pena..

timeout /t 2 /nobreak >nul

cls 

timeout /t 2 /nobreak >nul

color 0f

echo iniciando o flash..

timeout /t 2 /nobreak >nul

cls 

timeout /t 1 /nobreak >nul

color 0A
%ADB%\fastboot flash partition gpt.bin

color 0B
%ADB%\fastboot flash bootloader bootloader.img

color 0E
%ADB%\fastboot flash vbmeta vbmeta.img

color 0C
%ADB%\fastboot flash vbmeta_system vbmeta_system.img

color 0D
%ADB%\fastboot flash radio radio.img

color 0F
%ADB%\fastboot flash bluetooth BTFM.bin

color 0A
%ADB%\fastboot flash dsp dspso.bin

color 0B
%ADB%\fastboot flash logo logo.bin

color 0E
%ADB%\fastboot flash boot boot.img

color 0C
%ADB%\fastboot flash vendor_boot vendor_boot.img

color 0D
%ADB%\fastboot flash dtbo dtbo.img

for %%f in ("super.img_sparsechunk.*") do (
    color 0A
    %ADB%\fastboot flash super "%%f"
)

color 0F
%ADB%\fastboot erase debug_token
%ADB%\fastboot erase carrier
%ADB%\fastboot erase userdata
%ADB%\fastboot erase metadata
%ADB%\fastboot erase ddr

color 0B
%ADB%\fastboot oem fb_mode_clear
%ADB%\fastboot oem config unset console
%ADB%\fastboot oem config unset cmdl

color 0C
%ADB%\fastboot reboot

timeout /t 2 /nobreak >nul

espere o dispositivo dar boot, logo apos que der boot certinho, desligue-o e entre no modo bootloader para fazer o bloqueio.

pause

timeout /t 2 /nobreak >nul

echo 1 -- comando de bloqueio bloqueio 1
echo 2 -- comando de bloqueio bloqueio 2
echo 2 -- os 2 sao comandos diferentes para fazer o bloqueio.

set /p opcao=Digite sua escolha (1 ou 2): 

if "%opcao%"=="1" goto bloqueio1
if "%opcao%"=="2" goto bloqueio2

:bloqueio1

%ADB%\fastboot oem lock

pause
exit

:bloqueio2

%ADB%\fastboot flashing lock

pause
exit