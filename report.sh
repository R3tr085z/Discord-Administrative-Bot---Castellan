#!/bin/bash
raport="raport_$(date +%Y%m%d_%H%M%S).txt"

 {
   echo "======================"
   echo "   RAPORT SYSTEMOWY   "
   echo "======================"
   echo ""
   echo "Data raportu:"
    date
   echo ""
   echo "Nazwa hosta"
    hostname
   echo ""
   echo "Czas pracy systemu: "
    uptime
   echo ""
   echo "Aktualnie zalogowani uzytkownicy"
    who
   echo ""
   echo "Uzycie pamieci RAM:"
    free -h
   echo ""
   echo "Uzycie dyskow: "
    df -h
   echo ""
   echo "Status uslugi SSH:"
    systemctl status ssh --no-pager
   echo ""
   echo "Informacje o jadrze:"
    uname -a
   echo ""
   echo "Adresy IP"
    ip a
   echo ""
   echo "Uzytkownicy systemu:"
    cut -d: -f1 /etc/passwd
   echo ""
 } > "$raport"
 echo "Raport zostal zapisany do pliku: $raport" >> admin.log
 cat "$raport"