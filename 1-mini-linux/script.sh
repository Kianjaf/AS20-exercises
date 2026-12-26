#!/bin/bash
#
# This script collects system information (RECON-SCRIPT)
#
# Author: Kian Jafari
# Last Update: 2026-12-15

# Färgkoder för snyggare utdata
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
XX='\033[0m'   # Återställer färg

# Rensa skärmen och skriv ut en banner
clear
echo -e "${YELLOW}***************************************************"
echo " Välkommen till mitt RECON-skript för Linux-miljö"
echo " Körs av: $USER | Datum: $(date '+%Y-%m-%d %H:%M:%S')"
echo -e "***************************************************${XX}"

# 1. SYSTEM & KERNEL
echo -e "\n${GREEN}[+] SYSTEMINFORMATION (OS & Kernel)${XX}"
uname -a

# 2. HARDWARE
echo -e "\n${GREEN}[+] HARDWARE (CPU & RAM)${XX}"
lscpu | grep "Model name"
free -h

#3. Network  
echo -e "\n${GREEN}[+] NETWORK (IP & DATA)${XX}"
ip a | grep "inet " 
