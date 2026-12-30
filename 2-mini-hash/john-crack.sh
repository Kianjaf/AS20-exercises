#!/bin/bash
#
# john-crack.sh — Ordlisteattack (dictionary attack) med John the Ripper
# mot Linux-lösenordshashar (t.ex. yescrypt $y$, SHA-512 $6$).
#
# Tar emot EN shadow-rad eller en FIL med shadow-poster, extraherar
# användarnamn + hashsträng till en tillfällig arbetsfil, säkerställer att
# ordlistan rockyou.txt finns, och kör John the Ripper mot den.
#
# Inget lösenord och inget facit är hårdkodat — allt kommer från indata.
#
# Användning:
#   ./john-crack.sh 'kali:$y$j9T$...salt...$...digest...:20620:0:99999:7:::'
#   ./john-crack.sh /etc/shadow
#   sudo ./john-crack.sh            # (utan argument läses sista raden i /etc/shadow)
#
# OBS: Endast i utbildningssyfte. Kör bara mot hashar du själv äger.

set -euo pipefail

WORDLIST_GZ="/usr/share/wordlists/rockyou.txt.gz"
WORDLIST="/usr/share/wordlists/rockyou.txt"
WORKFILE="$(mktemp /tmp/john-hashes.XXXXXX)"

# Städa upp arbetsfilen när skriptet avslutas
cleanup() { rm -f "$WORKFILE"; }
trap cleanup EXIT

# ---------------------------------------------------------------------------
# 1. Läs in indata: en fil med shadow-poster, en enskild shadow-rad som
#    argument, eller (utan argument) sista raden i /etc/shadow.
# ---------------------------------------------------------------------------
RAW="$(mktemp /tmp/john-input.XXXXXX)"
trap 'rm -f "$WORKFILE" "$RAW"' EXIT

if [ "$#" -ge 1 ] && [ -f "$1" ]; then
    echo "[*] Läser shadow-poster från fil: $1"
    cat "$1" > "$RAW"
elif [ "$#" -ge 1 ]; then
    echo "[*] Läser shadow-rad från argument"
    printf '%s\n' "$1" > "$RAW"
else
    echo "[*] Inget argument — läser sista raden i /etc/shadow (kräver root)"
    sudo tail -n 1 /etc/shadow > "$RAW"
fi

# ---------------------------------------------------------------------------
# 2. Extrahera relevanta fält (användarnamn + hash) till arbetsfilen.
#    Shadow-format: user:HASH:lastchg:min:max:warn:...
#    Vi behåller endast rader som faktiskt innehåller en hash ($...$).
# ---------------------------------------------------------------------------
awk -F: '$2 ~ /^\$/ { print $1 ":" $2 }' "$RAW" > "$WORKFILE"

if [ ! -s "$WORKFILE" ]; then
    echo "ERROR: Hittade inga giltiga hashar i indata." >&2
    echo "       Kontrollera att posten har formatet  user:\$y\$...:..." >&2
    exit 1
fi

echo "[*] Extraherade följande användare/hashar till arbetsfil:"
cut -d: -f1 "$WORKFILE" | sed 's/^/      - /'

# ---------------------------------------------------------------------------
# 3. Säkerställ att ordlistan rockyou.txt finns (packa upp .gz vid behov).
# ---------------------------------------------------------------------------
if [ ! -f "$WORDLIST" ]; then
    if [ -f "$WORDLIST_GZ" ]; then
        # /usr/share/wordlists är oftast inte skrivbar — packa upp bredvid oss
        # om vi får skriva där, annars till en skrivbar plats i hemkatalogen.
        if [ -w "$(dirname "$WORDLIST")" ]; then
            echo "[*] Packar upp ordlistan rockyou.txt.gz ..."
            gunzip -k "$WORDLIST_GZ"
        else
            WORDLIST="$HOME/rockyou.txt"
            if [ ! -f "$WORDLIST" ]; then
                echo "[*] Packar upp rockyou.txt.gz till $WORDLIST ..."
                gunzip -c "$WORDLIST_GZ" > "$WORDLIST"
            fi
        fi
    else
        echo "ERROR: Hittar varken $WORDLIST eller $WORDLIST_GZ" >&2
        echo "       Installera med: sudo apt install wordlists" >&2
        exit 1
    fi
fi
echo "[*] Ordlista: $WORDLIST ($(wc -l < "$WORDLIST") ord)"

# Kontrollera att john finns
if ! command -v john &> /dev/null; then
    echo "ERROR: John the Ripper är inte installerat!" >&2
    echo "       Installera med: sudo apt install john" >&2
    exit 1
fi

# ---------------------------------------------------------------------------
# 4. Kör John the Ripper med ordlistan, visa sedan resultatet med --show.
# ---------------------------------------------------------------------------
echo "=================================================="
echo "[*] Startar John the Ripper (ordlisteattack) ..."
echo "    (tryck på mellanslag under körning för statusutskrift)"
echo "=================================================="

john --wordlist="$WORDLIST" "$WORKFILE" || true

echo "=================================================="
echo "[!] Knäckta lösenord (john --show):"
echo "=================================================="
john --show "$WORKFILE"
echo "=================================================="
echo "[*] Klart."
