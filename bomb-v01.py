import subprocess
import os
import sys
import json

CONFIG_FILE = "config.json"
config = {}

def load_config():
    """Carrega config do arquivo ou pede ao usuário se não existir."""
    global config
    if os.path.exists(CONFIG_FILE):
        with open(CONFIG_FILE, "r", encoding="utf-8") as f:
            config = json.load(f)
        print("✅ Configuração carregada")
    else:
        print("⚠️ Nenhum config salvo, vamos configurar agora...")
        configurar_pastas()

def save_config():
    """Salva config atual em arquivo JSON."""
    with open(CONFIG_FILE, "w", encoding="utf-8") as f:
        json.dump(config, f, indent=4)
    print("💾 Configuração salva em", CONFIG_FILE)
    
def configurar_pastas():
    """Pergunta ao usuário os caminhos e salva."""
    global config
    config["BASE"] = input("Digite o caminho BASE: ").strip()
    config["ADB"] = input("Digite o caminho da pasta ADB: ").strip()
    config["SYSTEM"] = input("Digite o caminho da pasta SYSTEM: ").strip()
    config["CUSTOM"] = input("Digite o caminho da pasta CUSTOM: ").strip()
    config["TWRP"] = input("Digite o caminho da pasta TWRP: ").strip()
    save_config()

def run_cmd(cmd):
    """Executa comando externo e mostra saída/erro."""
    print(f">>> {cmd}")
    result = subprocess.run(cmd, shell=True, capture_output=True, text=True)
    if result.returncode == 0:
        print(result.stdout.strip())
    else:
        print("Erro:", result.stderr.strip())
    return result.returncode

def flash_stock(stock_path):
    """Instalação completa da stock ROM."""
    files = [
        ("partition", "gpt.bin"),
        ("bootloader", "bootloader.img"),
        ("vbmeta", "vbmeta.img", "--disable-verity --disable-verification"),
        ("vbmeta_system", "vbmeta_system.img"),
        ("radio", "radio.img"),
        ("bluetooth", "BTFM.bin"),
        ("dsp", "dspso.bin"),
        ("logo", "logo.bin"),
        ("boot", "boot.img"),
        ("vendor_boot", "vendor_boot.img"),
        ("dtbo", "dtbo.img"),
    ]

    for part, fname, *extra in files:
        path = os.path.join(stock_path, fname)
        if os.path.exists(path):
            cmd = f"{config['ADB']}\\fastboot {' '.join(extra)} flash {part} \"{path}\""
            run_cmd(cmd)

    # super.img_sparsechunk.*
    for i in range(20):  # ajusta conforme necessário
        chunk = os.path.join(stock_path, f"super.img_sparsechunk.{i}")
        if os.path.exists(chunk):
            run_cmd(f"{config['ADB']}\\fastboot flash super \"{chunk}\"")

    # Erases
    for part in ["debug_token", "carrier", "userdata", "metadata", "ddr"]:
        run_cmd(f"{config['ADB']}\\fastboot erase {part}")

    # OEM configs
    run_cmd(f"{config['ADB']}\\fastboot oem fb_mode_clear")
    run_cmd(f"{config['ADB']}\\fastboot oem config unset console")
    run_cmd(f"{config['ADB']}\\fastboot oem config unset cmdl")

    run_cmd(f"{config['ADB']}\\fastboot reboot")
    print("✅ Stock ROM instalada")

def install_custom_rom(romname):
    """Instala uma custom ROM pelo nome da pasta."""
    rompath = os.path.join(config["CUSTOM"], romname)
    if not os.path.exists(rompath):
        print(f"❌ ERRO: Pasta {rompath} não encontrada!")
        return

    boot = os.path.join(rompath, "boot.img")
    if os.path.exists(boot):
        run_cmd(f"{config['ADB']}\\fastboot flash boot \"{boot}\"")

    # dtbo/vendor_boot
    for f in os.listdir(rompath):
        if f.startswith("dtbo") and f.endswith(".img"):
            run_cmd(f"{config['ADB']}\\fastboot flash dtbo \"{os.path.join(rompath, f)}\"")
        if f.startswith("vendor_boot") and f.endswith(".img"):
            run_cmd(f"{config['ADB']}\\fastboot flash vendor_boot \"{os.path.join(rompath, f)}\"")

    input("Entre no recovery e selecione 'ADB Sideload'. Pressione Enter quando pronto...")

    zipfile = next((os.path.join(rompath, f) for f in os.listdir(rompath) if f.endswith(".zip")), None)
    if zipfile:
        run_cmd(f"{config['ADB']}\\adb sideload \"{zipfile}\"")
        print("✅ Custom ROM instalada")
    else:
        print("❌ Nenhum arquivo .zip encontrado")

def main_menu():
    while True:
        print("\n=== Menu Inicial ===")
        print("1 - Configurar pastas")
        print("2 - Instalar Stock ROM")
        print("3 - Instalar Custom ROM")
        print("0 - Sair")
        opcao = input("Escolha: ").strip()
        if opcao == "1":
            configurar_pastas()
        elif opcao == "2":
            flash_stock(config["SYSTEM"])
        elif opcao == "3":
            roms = [d for d in os.listdir(config["CUSTOM"]) if os.path.isdir(os.path.join(config["CUSTOM"], d))]
            for i, r in enumerate(roms, 1):
                print(f"{i} - {r}")
            escolha = input("Digite o número da ROM: ").strip()
            try:
                idx = int(escolha) - 1
                if 0 <= idx < len(roms):
                    install_custom_rom(roms[idx])
            except ValueError:
                print("❌ Entrada inválida")
        elif opcao == "0":
            sys.exit(0)

if __name__ == "__main__":
    load_config()
    main_menu()
