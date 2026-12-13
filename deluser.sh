#!/bin/bash
user="$1"
odp="$2"
if ! id "$user" &>/dev/null
   then
      echo "nie znaleziono uzytkownika"
      return
   fi
   
   if [ "$odp" = "t" ]
   then
      userdel -r "$user"
   else
      userdel "$user"
   fi

   echo "Uzytkownik $user zostal usuniety" >> admin.log 