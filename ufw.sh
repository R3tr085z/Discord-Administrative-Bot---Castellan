#!/bin/bash

ACTION="$1"
PORT="$2"

case "$ACTION" in

   1)
     if [[ "$PORT" =~ ^[0-9]+$ ]]; then
        sudo ufw allow "$PORT"
        echo "Port $PORT zostal odblokowany." >> admin.log
        else
        echo "Niepoprawny numer portu" >> admin.log
        exit 1
        fi
    ;;
    2)
     if [[ "$PORT" =~ ^[0-9]+$ ]]; then
        sudo ufw deny "$PORT"
        echo "Port $PORT zostal zablokowany." >> admin.log
        else
        echo "Niepoprawny numer portu" >> admin.log
        exit 1
        fi
    ;;
    3)
     if [[ "$PORT" =~ ^[0-9]+$ ]]; then
        sudo ufw delete "$PORT"
        echo "Port $PORT zostal usuniety z reguly." >> admin.log
        else
        echo "Niepoprawny numer portu" >> admin.log
        exit 1
        fi
    ;;
    4)
     sudo ufw enable
     echo "Firewall zostal wlaczony" >> admin.log
    ;;
    5)
     sudo ufw disable
     echo "Firewall zostal wylaczony" >> admin.log
    ;;
    6)
     sudo ufw status numbered >> admin.log
    ;;
    *)
    echo "Niepoprawnie uzyta komenda! Hmph"
    exit 1
    ;;
esac