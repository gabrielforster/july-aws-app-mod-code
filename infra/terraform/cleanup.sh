#!/bin/bash

echo "Which resources to remove in AWS:";
echo "1. Legacy architecture"
echo "2. Cloud Native architecture"
echo "3. Frontend + Legacy architecture"
echo "4. Legacy Lab Prep architecture"
echo "5. Legacy Lab App architecture"

while :
do

read choice

case $choice in

  1)  scripts/cleanup-legacy.sh      
      exit;;

  2)  scripts/cleanup-cn.sh      
      exit;;  

  3)  scripts/cleanup-frontend.sh
      echo -e "Waiting to start the legacy architecture deletion..."
      sleep 5      
      scripts/cleanup-legacy.sh
      exit;;    

  4)  scripts/cleanup-legacy-lab-prep.sh      
      exit;; 

  5)  scripts/cleanup-legacy-lab-app.sh      
      exit;;              
  
  *) echo "invalid option";;
  
esac
  echo -n "Enter your menu choice [1-5]: "
done
