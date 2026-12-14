#!/bin/bash

# ==========================================
# AUTOMATYCZNY INSTALATOR I MENEDZER SSH
# SSH + NODE.JS + NPM + DOTENV
# ==========================================

# Sprawdzenie uprawnien administratora
if [ "$EUID" -ne 0 ]; then
    echo "Uruchom skrypt jako administrator!"
    echo "Uzyj: sudo ./instalacja_ssh.sh"
    exit 1
fi

# ==========================================
# FUNKCJE POMOCNICZE
# ==========================================

# Sprawdzanie instalacji SSH
sprawdz_ssh() {
    dpkg-query -W -f='${Status}' openssh-server 2>/dev/null |
    grep -q "install ok installed"
}

# Sprawdzanie instalacji Node.js
sprawdz_node() {
    command -v node >/dev/null 2>&1
}

# Sprawdzanie instalacji npm
sprawdz_npm() {
    command -v npm >/dev/null 2>&1
}

# Sprawdzanie instalacji dotenv
sprawdz_dotenv() {
    npm list -g dotenv --depth=0 >/dev/null 2>&1
}

# ==========================================
# INSTALACJA SSH
# ==========================================

instaluj_ssh() {

    echo "Aktualizowanie listy pakietow..."
    apt update || return 1

    echo "Instalowanie SSH..."
    apt install -y openssh-server || return 1

    systemctl enable --now ssh || return 1

    echo "SSH zostalo zainstalowane i uruchomione!"
}

# ==========================================
# AKTUALIZACJA SSH
# ==========================================

aktualizuj_ssh() {

    echo "Sprawdzanie aktualizacji..."
    apt update || return 1

    echo "Aktualizowanie SSH..."
    apt install --only-upgrade -y openssh-server || return 1

    echo "Aktualizacja SSH zakonczona!"
}

# ==========================================
# CZYSTA REINSTALACJA SSH
# ==========================================

reinstaluj_ssh() {

    echo "UWAGA! Ta operacja usunie SSH i jego konfiguracje."

    read -r -p "Czy na pewno kontynuowac? (t/n): " decyzja

    if [[ "$decyzja" == "t" || "$decyzja" == "T" ]]; then

        apt purge -y openssh-server || return 1
        apt update || return 1
        apt install -y openssh-server || return 1

        systemctl enable --now ssh || return 1

        echo "Reinstalacja SSH zakonczona!"

    else
        echo "Anulowano reinstalacje."
    fi
}

# ==========================================
# INSTALACJA NODE.JS, NPM I DOTENV
# ==========================================

instaluj_node() {

    echo ""
    echo "========================================"
    echo " INSTALACJA NODE.JS, NPM I DOTENV"
    echo "========================================"

    # Instalacja Node.js i npm
    if ! sprawdz_node || ! sprawdz_npm; then

        echo "Brak Node.js lub npm."
        echo "Instalowanie wymaganych pakietow..."

        apt update || return 1
        apt install -y nodejs npm || return 1

    else
        echo "Node.js i npm sa juz zainstalowane."
    fi

    # Instalacja dotenv
    if ! sprawdz_dotenv; then

        echo "Brak biblioteki dotenv."
        echo "Instalowanie dotenv..."

        npm install -g dotenv || return 1

    else
        echo "Biblioteka dotenv jest juz zainstalowana."
    fi

    # Wyswietlenie wersji
    echo ""
    echo "ZAINSTALOWANE WERSJE:"
    echo "Node.js:"
    node --version

    echo "npm:"
    npm --version

    echo "dotenv:"
    npm list -g dotenv --depth=0

    echo ""
    echo "Srodowisko Node.js zostalo przygotowane!"
}

# ==========================================
# MENU ZARZADZANIA SSH
# ==========================================

menu() {

    while true; do

        echo ""
        echo "========================================"
        echo " MENEDZER USLUGI SSH"
        echo "========================================"
        echo "1. Aktualizacja SSH"
        echo "2. Czysta reinstalacja SSH"
        echo "3. Sprawdzenie statusu SSH"
        echo "4. Uruchomienie SSH"
        echo "5. Zatrzymanie SSH"
        echo "6. Restart SSH"
        echo "7. Instalacja / sprawdzenie Node.js, npm i dotenv"
        echo "8. Wyjscie"
        echo "========================================"

        read -r -p "Wybierz opcje: " wybor

        case "$wybor" in

            1)
                aktualizuj_ssh
                ;;

            2)
                reinstaluj_ssh
                ;;

            3)
                systemctl status ssh --no-pager
                ;;

            4)
                systemctl start ssh
                echo "Usluga SSH uruchomiona."
                ;;

            5)
                systemctl stop ssh
                echo "Usluga SSH zatrzymana."
                ;;

            6)
                systemctl restart ssh
                echo "Usluga SSH zrestartowana."
                ;;

            7)
                instaluj_node
                ;;

            8)
                echo "Zamykanie programu."
                exit 0
                ;;

            *)
                echo "Niepoprawna opcja! Sprobuj ponownie."
                ;;

        esac

    done
}

# ==========================================
# GLOWNA CZESC PROGRAMU
# ==========================================

echo ""
echo "========================================"
echo " AUTOMATYCZNY INSTALATOR"
echo "========================================"

# Sprawdzanie SSH

if sprawdz_ssh; then

    echo "Serwer SSH jest juz zainstalowany!"

    read -r -p "Czy chcesz wykonac dodatkowe operacje? (t/n): " decyzja

    if [[ "$decyzja" == "t" || "$decyzja" == "T" ]]; then
        menu
    fi

else

    echo "Serwer SSH nie jest zainstalowany!"

    read -r -p "Czy chcesz go teraz zainstalowac? (t/n): " decyzja

    if [[ "$decyzja" == "t" || "$decyzja" == "T" ]]; then
        instaluj_ssh || exit 1
    else
        echo "Instalacja SSH zostala pominieta."
    fi

fi

# Sprawdzanie i instalacja Node.js, npm i dotenv

echo ""
read -r -p "Czy sprawdzic i przygotowac Node.js, npm i dotenv? (t/n): " decyzja

if [[ "$decyzja" == "t" || "$decyzja" == "T" ]]; then
    instaluj_node || exit 1
else
    echo "Pominieto instalacje srodowiska Node.js."
fi

echo ""
echo "========================================"
echo " PROGRAM ZAKONCZYL DZIALANIE"
echo "========================================"

exit 0
