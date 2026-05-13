#!/usr/bin/env bash
RED='\e[31m'
YELLOW="\e[33m"
END="\e[0m"

echo "==============================="
echo "🔥 Failed Login Detector"
echo "==============================="

file="/var/log/auth.log"

echo "Type 1 if you want to use awk"
echo "Type 2 if you want to use regex"

read -p "Enter your choice => " choice

if [[ "$choice" == "1" ]]
then
    echo
    echo -e "Using awk method..."
    
    grep "Failed" "$file" \
    | awk '{print $11}' \
    | sort \
    | uniq -c \
    | sort -nr \
    | while read count ip
    do
      echo -e "${RED}$ip${END} -> ${YELLOW}$count attempts${END}"
    done

elif [[ "$choice" == "2" ]]
then
    echo
    echo "Using regex method..."
    
    grep "Failed" "$file" \
    | grep -Eo '[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+' \
    | sort \
    | uniq -c \
    | sort -nr \
    | while read count ip
    do
      echo -e "${RED}$ip${END} -> ${YELLOW}$count attempts${END}"
    done

else
    echo
    echo "Invalid choice"
    echo "Please enter only 1 or 2"
fi
