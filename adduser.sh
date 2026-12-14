#!/bin/bash

user="$1"
password="$2"
   if id "$user" &>/dev/null
   then
      echo "Uzytkownik juz istnieje"
   else
      sudo useradd -m -s /bin/bash "$user" && echo "Uzytkownik $user zostal utworzony" >> admin.log
      echo "$user:$password" | sudo chpasswd
   fi