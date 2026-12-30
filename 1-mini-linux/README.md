
# My Linux RECON Script

A simple bash script that collects data regarding a Linux system.

## What is collected

- **System:** kernel and architecture
- **Hardware:** CPU model, memory and disk usage
- **Network:** IP addresses, listening ports and other devices on the network
- **Users:** current user and accounts with root privileges (UID 0)
- **Security checks:** sudo version and SUID files
- **Privilege escalation checks:** sudo rules and file capabilities (from LinPEAS)

## Commands from LinPEAS

Two of the checks come from `linpeas.sh` in [PEASS-ng](https://github.com/peass-ng/PEASS-ng/tree/master/linPEAS):

| Command | What it finds | Why it matters |
| --- | --- | --- |
| `sudo -n -l` | Commands the current user may run with sudo (`-n` = never prompt for a password) | A rule that is too generous, such as `NOPASSWD` on an editor, can give root access |
| `getcap -r / 2>/dev/null` | Files with Linux capabilities | A program with `cap_setuid`, for example, can become root without being a SUID file |

A result is not proof of a vulnerability. It is something to investigate further.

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
