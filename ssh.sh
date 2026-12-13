#!/bin/bash

podopcja=
case $podopcja in

  1)
      systemctl status ssh --no-pager
      ;;

  2)
      systemctl start ssh

      if [ $? -eq 0 ]
      then
          echo "SSH uruchomione"
      else
          echo "Blad uruchamia SSH"
      fi
      ;;

  3)
      systemctl stop ssh
      if [ $? -eq 0 ]
      then
          echo "SSH zatrzymane"
      else
          echo "Blad zatrzymywania SSH"
      fi
      ;;

  4)
      systemctl restart ssh

      if [ $? -eq 0 ]
      then
          echo "SSH zostalo zresetowane"
      else
          echo "Blad restartu SSH"
      fi
      ;;

  5)
     sed -i 's/^#*PasswordAuthentication.*/PasswordAuthenitcation no/' /etc/ssh/sshd_config
     systemctl restart ssh
     echo "Wlaczono logowanie kluczem SSH"
     echo "Logowanie haslem zostalo wylaczone"
     ;;

  6)
     sed -i 's/^#*passwordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config
     systemctl restart ssh
     echo "Wlaczono logowanie haslem"
     ;;

  *)
      echo "Nieprawidlowa opcja"
      ;;
 esac