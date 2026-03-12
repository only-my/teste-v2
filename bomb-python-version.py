import os
import json
import subprocess

CONFIG_FILE = "config.json"

def carregar_config():
    if os.path.exists(CONFIG_FILE):
        with open(CONFIG_FILE, "r") as f:
            return json.load(f)
    return {}

def salvar_config(config):
    with open(CONFIG_FILE, "w") as f:
        json.dump(config, f, indent=4)

def perguntar_caminho(chave, mensagem):
    caminho = input(mensagem)
    if not os.path.exists(caminho):
        print(f"❌ Erro: caminho '{caminho}' não existe. Informe novamente.")
        return perguntar_caminho(chave, mensagem)
    return caminho      

def inicializar_config():
    config = carregar_config()
    if "adb" not in config:
        config["adb"] = perguntar_caminho("adb", "Digite o caminho da pasta ADB: ")
    if "roms" not in config:
        config["roms"] = perguntar_caminho("roms", "Digite o caminho da pasta de ROMs: ")
    if "recoverys" not in config:
        config["recoverys"] = perguntar_caminho("recoverys", "Digite o caminho da pasta de Recoverys: ")
    salvar_config(config)
    return config

def run_cmd(cmd):
    try:
        print(f"Executando: {' '.join(cmd)}")
        subprocess.run(cmd, check=True)
    except subprocess.CalledProcessError:
        print("❌ Erro ao executar comando!")

def instalar_stock(config):
    print("Instalando Stock ROM...")
    # Exemplo de comandos usando caminho salvo
    rom_path = os.path.join(config["roms"], "stock")
    run_cmd([os.path.join(config["adb"], "fastboot"), "flash", "vbmeta", os.path.join(rom_path, "vbmeta.img")])
    run_cmd([os.path.join(config["adb"], "fastboot"), "flash", "boot", os.path.join(rom_path, "boot.img")])

def instalar_custom(config):
    print("Instalando Custom ROM...")
    # Aqui você adiciona comandos específicos

def instalar_recovery(config):
    print("Instalando Recovery...")
    recovery_path = os.path.join(config["recoverys"], "recovery.img")
    run_cmd([os.path.join(config["adb"], "fastboot"), "flash", "recovery", recovery_path])

def menu(config):
    while True:
        print("\n=== Menu Universal ===")
        print("1 - Instalar Stock ROM")
        print("2 - Instalar Custom ROM")
        print("3 - Instalar Recovery")
        print("0 - Sair")
        escolha = input("Escolha: ")
        
        if escolha == "1":
            instalar_stock(config)
        elif escolha == "2":
            instalar_custom(config)
        elif escolha == "3":
            instalar_recovery(config)
        elif escolha == "0":
            break
        else:
            print("Opção inválida!")

if __name__ == "__main__":
    config = inicializar_config()
    menu(config)
