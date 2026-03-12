import os
import time
import subprocess

BASE = r"D:\setup"
ADB = os.path.join(BASE, "adb")

def run(cmd):
    print(f"Executando: {cmd}")
    subprocess.run(cmd, shell=True)

def pause():
    input("Pressione ENTER para continuar...")

# Introdução
mensagens = [
    "o caminho facil nem sempre e o melhor..",
    "o root e bom mas tem suas desventagens..",
    "infelizmente a sua historia com o root e custom rom chegou ao fim..",
    "agora avera uma nova que ira ajudar mais passoas ou nao",
    "isso tudo depende de voce..",
    "assim que voce apertar o enter a sua historia sera reescrita.."
]

for msg in mensagens:
    print(msg)
    time.sleep(2)

os.system("cls")
time.sleep(1)
print("faca valer a pena..")
time.sleep(2)
os.system("cls")
time.sleep(2)

print("iniciando o flash..")
time.sleep(2)
os.system("cls")
time.sleep(1)

# Flash das partições
flash_cmds = [
    f'"{ADB}\\fastboot" flash partition gpt.bin',
    f'"{ADB}\\fastboot" flash bootloader bootloader.img',
    f'"{ADB}\\fastboot" flash vbmeta vbmeta.img',
    f'"{ADB}\\fastboot" flash vbmeta_system vbmeta_system.img',
    f'"{ADB}\\fastboot" flash radio radio.img',
    f'"{ADB}\\fastboot" flash bluetooth BTFM.bin',
    f'"{ADB}\\fastboot" flash dsp dspso.bin',
    f'"{ADB}\\fastboot" flash logo logo.bin',
    f'"{ADB}\\fastboot" flash boot boot.img',
    f'"{ADB}\\fastboot" flash vendor_boot vendor_boot.img',
    f'"{ADB}\\fastboot" flash dtbo dtbo.img'
]

for cmd in flash_cmds:
    run(cmd)

# Super.img sparsechunks
for f in os.listdir(BASE):
    if f.startswith("super.img_sparsechunk"):
        run(f'"{ADB}\\fastboot" flash super "{f}"')

# Erase e OEM configs
erase_cmds = [
    f'"{ADB}\\fastboot" erase debug_token',
    f'"{ADB}\\fastboot" erase carrier',
    f'"{ADB}\\fastboot" erase userdata',
    f'"{ADB}\\fastboot" erase metadata',
    f'"{ADB}\\fastboot" erase ddr',
    f'"{ADB}\\fastboot" oem fb_mode_clear',
    f'"{ADB}\\fastboot" oem config unset console',
    f'"{ADB}\\fastboot" oem config unset cmdl',
    f'"{ADB}\\fastboot" reboot'
]

for cmd in erase_cmds:
    run(cmd)

time.sleep(2)
print("Espere o dispositivo dar boot, depois desligue e entre no modo bootloader para fazer o bloqueio.")
pause()

# Menu de bloqueio
print("1 -- comando de bloqueio 1")
print("2 -- comando de bloqueio 2")
opcao = input("Digite sua escolha (1 ou 2): ")

if opcao == "1":
    run(f'"{ADB}\\fastboot" oem lock')
    pause()
elif opcao == "2":
    run(f'"{ADB}\\fastboot" flashing lock')
    time.sleep(2)
    print("lembre-se")
    time.sleep(2)
    print("faca sua historia..")
    time.sleep(2)
    os.system("cls")
    time.sleep(2)
    print("o comeco..")
    time.sleep(2)
    os.system("cls")
    time.sleep(2)
    pause()
