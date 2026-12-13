#!/bin/bash

user="$1"
   if id "$user" &>/dev/null
   then
      echo "Uzytkownik juz istnieje"
   else
      sudo useradd -m -s /bin/bash "$user" && echo "Uzytkownik $user zostal utworzony" >> admin.log
   fi