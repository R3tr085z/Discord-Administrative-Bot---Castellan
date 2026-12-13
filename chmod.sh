#!/bin/bash

plik="$3"
sciezka="$1"
prawa="$2"

pelna_sciezka="$sciezka/$plik"

if [ ! -f "$pelna_sciezka" ]
   then
      echo "Plik nie istnieje!"
      exit 1
   fi
   chmod "$prawa" "$pelna_sciezka"
   echo "Uprawnienia dla $plik zostaly zmienione na $prawa, plik znajduje sie w $sciezka " >> admin.log