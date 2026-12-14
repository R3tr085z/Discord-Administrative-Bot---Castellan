#!/bin/bash


aktualizuj_ssh() {

    echo "Sprawdzanie aktualizacji..."
    apt update || return 1

    echo "Aktualizowanie SSH..."
    apt install --only-upgrade -y openssh-server || return 1

    echo "Aktualizacja SSH zakonczona!"
}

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

podopcja="$1"
case "$podopcja" in 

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

            *)
                echo "Niepoprawna opcja! Sprobuj ponownie."
                ;;

        esac