#!/bin/bash

# Sprawdzenie czy skrypt jest uruchomiony jako root
if [ "$EUID" -ne 0 ]; then
    echo "Uruchom jako root: sudo ./backup.sh"
    exit 1
fi

KATALOG="/var/backups/ssh_projekt"
PROJEKT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$KATALOG/syn" "$KATALOG/ojciec" "$KATALOG/dziadek"

# --- TWORZENIE KOPII (DZIADEK - OJCIEC - SYN) ---
zrob_backup() {
    POZIOM="$1"

    # Jesli nie podano poziomu recznie, wybierz automatycznie wg daty
    if [ -z "$POZIOM" ]; then
        if [ "$(date +%d)" == "01" ]; then
            POZIOM="dziadek"   # 1. dzien miesiaca
        elif [ "$(date +%u)" == "7" ]; then
            POZIOM="ojciec"    # Niedziela (7. dzien tygodnia)
        else
            POZIOM="syn"       # Pozostale dni
        fi
    fi

    DATA=$(date +%Y-%m-%d_%H-%M-%S)
    PLIK="$KATALOG/$POZIOM/backup_${POZIOM}_${DATA}.tar.gz"

    # Zbieranie plikow konfiguracyjnych, logow, raportow i katalogu projektu
    SCIEZKI=()
    for cel in \
        /etc/ssh \
        /etc/ufw \
        /etc/passwd \
        /etc/shadow \
        /etc/group \
        /etc/gshadow \
        /var/log/auth.log \
        /var/log/ufw.log \
        /var/log/syslog \
        /home/student/castellan \
        "$PROJEKT_DIR"; do
        [ -e "$cel" ] && SCIEZKI+=("$cel")
    done

    # Dodanie logow (admin.log) i raportow (raport_*.txt) zapisanych w katalogach domowych
    while IFS= read -r plik_log; do
        SCIEZKI+=("$plik_log")
    done < <(find /home/student /root -maxdepth 1 \( -name "admin.log" -o -name "raport_*.txt" \) 2>/dev/null)

    # Usuniecie ewentualnych duplikatow sciezek
    mapfile -t UNIKALNE_SCIEZKI < <(printf "%s\n" "${SCIEZKI[@]}" | sort -u)

    # Pakowanie ustawien, logow, raportow oraz plikow projektu
    tar --ignore-failed-read -czf "$PLIK" "${UNIKALNE_SCIEZKI[@]}" 2>/dev/null
    echo "Utworzono kopie [$POZIOM]: $PLIK"

    # Rotacja - zostawiamy tylko najnowsze kopie, starsze usuwamy
    ls -1t "$KATALOG/syn"/*.tar.gz 2>/dev/null | tail -n +8 | xargs -r rm -f      # max 7 (dzienne)
    ls -1t "$KATALOG/ojciec"/*.tar.gz 2>/dev/null | tail -n +5 | xargs -r rm -f   # max 4 (tygodniowe)
    ls -1t "$KATALOG/dziadek"/*.tar.gz 2>/dev/null | tail -n +13 | xargs -r rm -f # max 12 (miesieczne)
}

# --- PRZYWRACANIE OSTATNIEJ KOPII ---
przywroc_backup() {
    # Szukamy najnowszego pliku .tar.gz ze wszystkich folderow
    OSTATNI=$(ls -1t "$KATALOG"/*/*.tar.gz 2>/dev/null | head -n 1)

    if [ -z "$OSTATNI" ]; then
        echo "Brak kopii zapasowych do przywrocenia!"
        exit 1
    fi

    tar -xzf "$OSTATNI" -C /
    systemctl restart ssh
    ufw reload 2>/dev/null
    echo "Przywrocono ustawienia z pliku: $OSTATNI"
}

# --- WYSWIETLANIE LISTY KOPII ---
lista_kopii() {
    echo "=== KOPIE DZIADEK (miesieczne) ==="
    ls -lh "$KATALOG/dziadek" 2>/dev/null
    echo "=== KOPIE OJCIEC (tygodniowe) ==="
    ls -lh "$KATALOG/ojciec" 2>/dev/null
    echo "=== KOPIE SYN (dzienne) ==="
    ls -lh "$KATALOG/syn" 2>/dev/null
}

# --- WYBOR DZIALANIA PO ARGUMENCIE ---
case "$1" in
    backup|"") zrob_backup "$2" ;;
    restore)   przywroc_backup ;;
    list)      lista_kopii ;;
    *)         echo "Uzycie: sudo ./backup.sh [backup|restore|list]" ;;
esac
