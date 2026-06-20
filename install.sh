#!/bin/bash

# ===============================
# 🔐 BULKNODES PRIVATE PANEL
# Licensed Installer v1.0
# Unauthorized use prohibited
# ===============================

# 🎨 Colors
RED="\e[31m"
GREEN="\e[32m"
YELLOW="\e[33m"
CYAN="\e[36m"
MAGENTA="\e[35m"
RESET="\e[0m"

# 🔑 LICENSE SYSTEM
LICENSE_KEY="hypercrackedbyadityashree94frostykapapaloverofnancy"

echo -e "${CYAN}=====================================${RESET}"
echo -e "${MAGENTA}   BULKNODES PRIVATE CONTROL PANEL   ${RESET}"
echo -e "${CYAN}=====================================${RESET}"
echo ""

read -p "Enter License Key: " USER_KEY

if [[ "$USER_KEY" != "$LICENSE_KEY" ]]; then
    echo -e "${RED}❌ Invalid License Key! Access Denied.${RESET}"
    exit 1
fi

echo -e "${GREEN}✔ License Verified. Access Granted.${RESET}"
sleep 1

draw_box() {
    echo -e "${CYAN}╔══════════════════════════════════════╗${RESET}"
    echo -e "${CYAN}║${MAGENTA}     BULKNODES CONTROL PANEL        ${CYAN}║${RESET}"
    echo -e "${CYAN}║${GREEN}        Licensed Version v1.0       ${CYAN}║${RESET}"
    echo -e "${CYAN}╚══════════════════════════════════════╝${RESET}"
}

pause() {
    echo ""
    read -p "   Press Enter to continue..." dummy
}

status_msg() {
    local type="$1"
    local msg="$2"
    case "$type" in
        INFO)  echo -e "${CYAN}[INFO]${RESET} $msg" ;;
        OK)    echo -e "${GREEN}[OK]${RESET} $msg" ;;
        ERROR) echo -e "${RED}[ERROR]${RESET} $msg" ;;
        *)     echo "$msg" ;;
    esac
}

while true; do
    clear

    if command -v blueprint >/dev/null 2>&1; then
        status="${GREEN}● ONLINE${RESET}"
        installed=true
    else
        status="${RED}● OFFLINE${RESET}"
        installed=false
    fi

    draw_box
    echo ""
    echo -e "   Blueprint Status : $status"
    echo ""
    echo -e "   ${YELLOW}[1]${RESET} Blueprint"
    echo -e "   ${YELLOW}[2]${RESET} Theme"
    echo -e "   ${YELLOW}[3]${RESET} Extensions"
    echo -e "   ${YELLOW}[4]${RESET} Hyper V1 🚀"
    echo ""
    echo -e "   ${RED}[0] Exit${RESET}"
    echo ""

    read -p "   ➤ Select Option : " main

    case $main in

        1)
            while true; do
                clear

                if command -v blueprint >/dev/null 2>&1; then
                    status="${GREEN}● ONLINE${RESET}"
                    installed=true
                else
                    status="${RED}● OFFLINE${RESET}"
                    installed=false
                fi

                draw_box
                echo ""
                echo -e "   ${CYAN}BULKNODES BLUEPRINT PANEL${RESET}"
                echo -e "   Status : $status"
                echo ""

                if [ "$installed" = false ]; then
                    echo -e "   ${GREEN}[1] Install${RESET}"
                    echo -e "   ${RED}[0] Back${RESET}"
                else
                    echo -e "   ${GREEN}[1] Reinstall${RESET}"
                    echo -e "   ${GREEN}[2] Update${RESET}"
                    echo -e "   ${GREEN}[3] Info${RESET}"
                    echo -e "   ${GREEN}[4] Version${RESET}"
                    echo -e "   ${RED}[5] Uninstall${RESET}"
                    echo -e "   ${RED}[0] Back${RESET}"
                fi

                echo ""
                read -p "   ➤ Select : " bp

                case $bp in
                    1)
                        if [ "$installed" = false ]; then
                            echo -e "${CYAN}Installing Blueprint...${RESET}"
                            rm -f /etc/apt/keyrings/nodesource.gpg 2>/dev/null
                            yes | bash <(curl -s https://raw.githubusercontent.com/nobita329/Nobita-Cloud/refs/heads/main/thame/install.sh)
                        else
                            yes | blueprint -rerun-install
                        fi
                        pause
                        ;;
                    2)
                        yes | blueprint -upgrade
                        pause
                        ;;
                    3)
                        blueprint -info
                        pause
                        ;;
                    4)
                        blueprint -version
                        pause
                        ;;
                    5)
                        echo -e "${RED}Removing Blueprint (BulkNodes Edition)...${RESET}"
                        path=$(which blueprint 2>/dev/null)

                        if [ -n "$path" ]; then
                            systemctl stop pterodactyl-queue 2>/dev/null || true
                            rm -f "$path"

                            rm -rf ~/.blueprint
                            rm -rf ~/.config/blueprint
                            rm -rf /var/www/pterodactyl/.blueprint
                            rm -rf /var/www/pterodactyl/app/BlueprintFramework
                            rm -rf /var/www/pterodactyl/extensions
                            rm -rf /etc/blueprint

                            rm -f /etc/systemd/system/blueprint* 2>/dev/null
                            rm -f /etc/systemd/system/pteroq.service 2>/dev/null

                            systemctl daemon-reload 2>/dev/null || true

                            echo -e "${GREEN}✔ Successfully removed BulkNodes Blueprint Edition${RESET}"
                        else
                            echo -e "${RED}Not installed${RESET}"
                        fi
                        pause
                        ;;
                    0)
                        break
                        ;;
                esac
            done
            ;;

        2)
            clear
            draw_box
            echo -e "${CYAN}Launching BulkNodes Theme...${RESET}"
            bash <(curl -s https://raw.githubusercontent.com/nobita329/Nobita-Cloud/refs/heads/main/thame/thames.sh)
            pause
            ;;

        3)
            clear
            draw_box
            echo -e "${CYAN}Launching BulkNodes Extensions...${RESET}"
            bash <(curl -s https://raw.githubusercontent.com/nobita329/Nobita-Cloud/refs/heads/main/thame/Extension2.sh)
            pause
            ;;

        4)
            clear
            draw_box
            echo -e "${MAGENTA}Launching Hyper V1 (BulkNodes Edition)...${RESET}"
            wget -O installer.sh https://r2.rolexdev.tech/hyperv1/installer.sh
            chmod +x installer.sh
            sudo ./installer.sh
            rm installer.sh

            cd /var/www/pterodactyl
            php artisan view:clear
            php artisan config:clear
            chown -R www-data:www-data /var/www/pterodactyl/*
            php artisan queue:restart
            pause
            ;;

        0)
            echo -e "${RED}Exiting BulkNodes Panel...${RESET}"
            exit
            ;;

        *)
            echo -e "${RED}Invalid option${RESET}"
            sleep 1
            ;;
    esac
done
