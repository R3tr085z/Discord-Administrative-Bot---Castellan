#!/bin/bash
grupa="$2"
user="$3"
number="$1"

case $number in

    1)
        if ! id "$user" &>/dev/null
        then
            echo "Uzytkownik nie istnieje"
            return
        fi

        if ! getent group "$grupa" &>/dev/null
        then
            echo "Grupa nie istnieje"
            return
        fi

       sudo usermod -aG "$grupa" "$user"
        echo "Dodano $user do grupy $grupa" >> admin.log
        ;;
   2)
       if ! id "$user" &>/dev/null
       then
           echo "Uzytkownik nie istnieje"
           return
       fi

       if ! getent group "$grupa" &>/dev/null
       then
           echo "Grupa nie istnieje"
           return
       fi

       sudo gpasswd -d "$user" "$grupa"
       echo "Usunieto $user z grupy $grupa" >> admin.log
       ;;
  3)
      if getent group "$grupa" &>/dev/null
      then
          echo "Grupa juz istnieje"
      else
          sudo groupadd "$grupa"
          echo "Utworzono grupe $grupa" >> admin.log
      fi
      ;;
  4)
      if ! getent group "$grupa" &>/dev/null
      then
          echo "Grupa nie istnieje"
      else
          sudo groupdel "$grupa"
          echo "Usunieto grupe $grupa" >> admin.log
      fi
      ;;
  *)
     echo "Nieprawidlowa opcja"
     ;;
 esac