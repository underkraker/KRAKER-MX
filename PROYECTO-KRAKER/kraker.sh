#!/bin/bash
# SCRIPT MOD KRAKER MX 2026 - REPLICA FUNCIONAL

# --- COLORES ---
R='\033[1;31m'; G='\033[1;32m'; Y='\033[1;33m'; B='\033[1;34m'; C='\033[1;36m'; W='\033[1;37m'

# --- BANNER ---
banner() {
    clear
    echo -e "${C}======================================================"
    echo -e "${W}   _  __ ____   ___   _  __  ___  ___    MX "
    echo -e "${W}  | |/ // __ \ / _ | | |/ / / _ \/ _ \  MOD "
    echo -e "${W}  | ' // /_/ // __ | | ' / / , _/ , _/  2026"
    echo -e "${W}  |_|\_\\\\____//_/ |_| |_|\\_\\/_/|_/_/|_|  VPS "
    echo -e "${C}======================================================"
    echo -e "${Y} SCRIPT MOD: ${W}KRAKER MX        ${Y}By: ${W}KRAKER"
    echo -e "${C}------------------------------------------------------${W}"
}

# --- MENÚ PRINCIPAL ---
menu() {
    banner
    echo -e "${Y} IP: ${W}$(hostname -I | awk '{print $1}')"
    echo -e "${C}------------------------------------------------------"
    echo -e "${G}[01]${W} GESTIÓN DE USUARIOS (SSH/SSL)"
    echo -e "${G}[02]${W} PROTOCOLOS (SSL/SLOWDNS/DROPBEAR)"
    echo -e "${G}[03]${W} HERRAMIENTAS Y OPTIMIZACIÓN"
    echo -e "${G}[04]${W} INSTALAR BADVPN (7300)"
    echo -e "${G}[05]${W} REINICIAR SERVICIOS"
    echo -e "${R}[00]${W} SALIR"
    echo -e "${C}------------------------------------------------------"
    read -p " KRAKER-MX > " opc
    case $opc in
        1|01) menu_usuarios ;;
        2|02) menu_protocolos ;;
        3|03) menu_herramientas ;;
        0|00) exit 0 ;;
        *) menu ;;
    esac
}

# --- FUNCIONES SECUNDARIAS ---
menu_usuarios() {
    banner
    echo -e "${G}[1]${W} Crear Usuario"
    echo -e "${G}[2]${W} Eliminar Usuario"
    echo -e "${G}[0]${W} Volver"
    read -p " Opción: " ou
    case $ou in
        1) read -p "User: " u; read -p "Pass: " p; useradd -M -s /bin/false $u; echo "$u:$p" | chpasswd; echo -e "${G}Listo!${W}"; sleep 2; menu_usuarios ;;
        *) menu ;;
    esac
}

menu_protocolos() {
    banner
    echo -e "${G}[1]${W} Instalar Stunnel4 (SSL)"
    echo -e "${G}[2]${W} Abrir Puertos"
    echo -e "${G}[0]${W} Volver"
    read -p " Opción: " op; menu
}

menu_herramientas() {
    banner
    echo -e "${G}[1]${W} Limpiar Caché RAM"
    echo -e "${G}[2]${W} Actualizar Sistema"
    echo -e "${G}[0]${W} Volver"
    read -p " Opción: " oh; menu
}

# Iniciar programa
menu