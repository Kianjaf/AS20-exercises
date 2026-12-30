#!/bin/bash
exec > >(tee data.txt) #Saving output 

#
# This script collects system information (RECON-SCRIPT)
#
# Author: Kian Jafari
# Last Update: 2026-12-30

# Color codes for cleaner output
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
PURPLE='\033[0;35m'
XX='\033[0m'   # Resets color

# Clear the screen and print a banner
clear
echo -e "${YELLOW}"
cat << 'EOF'
 __  ____   __  ____  _____ ____ ___  _   _
|  \/  \ \ / / |  _ \| ____/ ___/ _ \| \ | |
| |\/| |\ V /  | |_) |  _|| |  | | | |  \| |
| |  | | | |   |  _ <| |__| |__| |_| | |\  |
|_|  |_| |_|   |_| \_\_____\____\___/|_| \_|
EOF
echo -e "\n${YELLOW}***************************************************"
echo " Welcome to my  RECON script for Linux environments"
echo " Run by: $USER | Date: $(date '+%Y-%m-%d %H:%M:%S')"
echo -e "***************************************************${XX}"

# 1. SYSTEM & KERNEL
echo -e "\n${GREEN}[+] SYSTEM INFORMATION (OS & Kernel)${XX}"
echo -e "\n${PURPLE}[*] --- KERNEL & ARCHITECTURE ---${XX}"
uname -a

# 2. HARDWARE
echo -e "\n${GREEN}[+] HARDWARE (CPU & RAM)${XX}"
echo -e "\n${PURPLE}[*] --- CPU MODEL ---${XX}"
lscpu | grep "Model name"
echo -e "\n${PURPLE}[*] --- MEMORY USAGE (RAM & SWAP) ---${XX}"
free -h
echo -e "\n${PURPLE}[*] --- CURRENT USAGE OF DISK ---${XX}"
df -h

#3. Network
echo -e "\n${GREEN}[+] NETWORK (IP & DATA)${XX}"
echo -e "\n${PURPLE}[*] --- IP ADDRESSES ---${XX}"
ip a | grep "inet "
echo -e "\n${PURPLE}[*] --- PORTS THAT ARE BEING LISTENED ON   ---${XX}"
ss -tuln
echo -e "\n${PURPLE}[*] --- OTHER DEVICES ON THE NETWORK ---${XX}"
ip neigh

#4. Users
echo -e "\n${GREEN}[+] USERS (USER DATA)${XX}"
echo -e "\n${PURPLE}[*] --- WHOAMI ---${XX}"
whoami
echo -e "\n${PURPLE}[*] --- ACCOUNTS THAT HAVE BEEN ASSIGNED ROOT PRIVILEGES (UID 0) ---${XX}"
cat /etc/passwd | grep ":x:0:"

#5. Security checks
echo -e "\n${GREEN}[+] SECURITY CHECKS${XX}"
echo -e "\n${PURPLE}[*] --- SUDO-VERSION ---${XX}"
sudo -V | grep "Sudo ver"
echo -e "\n${PURPLE}[*] --- LIST OF ALL SUID FILES ---${XX}"
sleep 0.5
echo "Searching, please wait a bit...">&2
find / -perm -4000 -type f 2>/dev/null
sleep 0.5
echo "The search is done above are the results">&2

#6. Privilege escalation checks
# Source: both commands below are taken from linpeas.sh (PEASS-ng)
# https://github.com/peass-ng/PEASS-ng/tree/master/linPEAS
echo -e "\n${GREEN}[+] PRIVILEGE ESCALATION CHECKS (FROM LINPEAS)${XX}"

# From linpeas.sh: sudo -n -l
# Lists what the current user may run with sudo. -n = never ask for a password
echo -e "\n${PURPLE}[*] --- SUDO RULES FOR CURRENT USER ---${XX}"
sudo -n -l 2>/dev/null || echo "No sudo rules shown (a password is required or sudo is not allowed)"

# From linpeas.sh: getcap -r / 2>/dev/null
# Lists files with capabilities, which give a program some of root's powers
echo -e "\n${PURPLE}[*] --- FILES WITH CAPABILITIES ---${XX}"
getcap -r / 2>/dev/null
