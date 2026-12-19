#!/bin/bash
# Simple menu system
echo "1. Show Date"
echo "2. Show Uptime"
echo "3. Exit"
read -p "Choose an option: " opt
case $opt in
  1) date ;;
  2) uptime ;;
  3) exit ;;
  *) echo "Invalid option" ;;
esac
