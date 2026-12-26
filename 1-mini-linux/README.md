
# My Linux RECON Script

A simple bash script that collects data regrding a Linux system.

## What is collected

- **System:** kernel and architecture
- **Hardware:** CPU model, memory and disk usage
- **Network:** IP addresses, listening ports and other devices on the network
- **Users:** current user and accounts with root privileges (UID 0)
- **Security checks:** sudo version and SUID files

## How to execute the script

In bash input:
1. `chmod +x script.sh` 
2. `./script.sh`

## Results

Results are stored in a data.txt file while being shown in the terminal itself.

## Screenshot

![Screenshot](dump.png)

## Script made by: 

Kian Jafari 
