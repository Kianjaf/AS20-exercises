# 2-mini-hash: Generate and crack MD5 hashes

A small exercise in password security: we generate random numeric passwords,
hash them with MD5 and then crack the hashes again with **Hashcat**.

> ⚠️ **For educational purposes only.** MD5 is cryptographically broken and
> should never be used to store real passwords. Only run this against hashes
> you own.

---

## Files in this folder

| File | What it does |
| --- | --- |
| `safe-hash.py` | Generates 10 random 11-digit passwords and prints their MD5 hashes (one per line). |
| `my_passwords.txt` | The 10 MD5 hashes to crack. |
| `crack-hash.sh` | Runs Hashcat (mask attack on 11 digits) and shows the cracked passwords. |
| `pwdned.png` | Screenshot of the cracked passwords (see below). |
| `john-crack.sh` | **Bonus:** dictionary attack with John the Ripper against a Linux `/etc/shadow` hash (e.g. yescrypt `$y$`) using the rockyou wordlist. |

---

## How to run it

1. **Generate hashes** (optional, `my_passwords.txt` already exists):
   ```bash
   ./safe-hash.py > my_passwords.txt
   ```
2. **Crack the hashes** with a mask attack (11 digits):
   ```bash
   ./crack-hash.sh
   ```
3. **Show the cracked passwords** directly from Hashcat's potfile:
   ```bash
   hashcat -m 0 my_passwords.txt --show --force
   ```
   | Flag | Meaning |
   | --- | --- |
   | `-m 0` | Hash type = MD5 |
   | `--show` | Show already cracked passwords (hash:password) |
   | `--force` | Ignore warnings (e.g. in a VM) |

---

## Result

Output from `hashcat -m 0 my_passwords.txt --show --force`, where each line is
`hash:password`:

![Cracked passwords from Hashcat](pwdned.png)

> 💡 The fact that 11-digit passwords can be cracked this quickly shows why real
> passwords need to be **longer, random and contain more character types** than
> just digits, and be stored with a slow, salted algorithm (e.g. bcrypt), not
> MD5.


---

## Bonus: dictionary attack against yescrypt with John the Ripper

On Linux, password hashes are stored in `/etc/shadow`. Modern Kali uses
**yescrypt** (prefix `$y$`), a memory-hard KDF that is deliberately slow per
guess, which cripples brute-force and GPU attacks. But a slow hash does **not**
protect a weak, common password: if an attacker gets the hash and runs an
offline attack against a wordlist, weak passwords still fall.

A shadow entry looks like this (fields separated by `:`):

```
kali:$y$j9T$usaPcD.bDqXgaTaDvVGid1$yhDKc5qBweKjG8AmcQbpkITvu4/2nSYTrT/98SgYln4:20620:0:99999:7:::
```

| Part | Meaning |
| --- | --- |
| `kali` | Username |
| `$y$` | Algorithm ID (yescrypt). `$6$`=SHA-512, `$1$`=MD5, `$2*$`=bcrypt, `$5$`=SHA-256 |
| `j9T$usaPcD.bDqXgaTaDvVGid1` | Cost parameters + salt (make the hash unique) |
| `yhDKc5qB...SgYln4` | The actual password digest (one-way) |
| `20620 0 99999 7` | Password-aging fields (last change / min / max / warning days) |

### `john-crack.sh` — what it does

The script takes a shadow entry as input and has **no hardcoded password or
answer**. Step by step:

1. **Reads input** — either a file of shadow entries (`./john-crack.sh /etc/shadow`),
   a single shadow line as an argument, or, with no argument, the last line of
   `/etc/shadow` (via `sudo`).
2. **Extracts the fields** — with `awk -F:` it keeps only `username:hash` for
   lines whose second field is a real hash (`$...`), and writes them to a
   temporary work file (cleaned up on exit).
3. **Ensures the wordlist is available** — unzips `rockyou.txt.gz` from
   `/usr/share/wordlists/`. Since that folder is usually read-only, it unpacks to
   `~/rockyou.txt` when it cannot write there.
4. **Runs John the Ripper** with the wordlist against the extracted hash, then
   shows the result with `john --show`.

### How to run

```bash
# A single shadow line (quote it so the shell keeps the $ signs):
./john-crack.sh 'testuser:$y$j9T$...salt...$...digest...:20620:0:99999:7:::'

# A whole shadow file:
sudo ./john-crack.sh /etc/shadow

# No argument: cracks the last line of /etc/shadow
sudo ./john-crack.sh
```

> If you don't have a standard `kali` user to test against, create one with:
> ```bash
> sudo useradd -m -s /bin/bash kali
> echo "kali:kali" | sudo chpasswd
> ```

### Result

Tested against a yescrypt hash generated for the weak password `iloveyou`
(which is in rockyou). John auto-detected the algorithm and cracked it:

```
Loaded 1 password hash (crypt, generic crypt(3) [?/64])
Cost 1 (algorithm [... 10:yescrypt ...]) is 10 for all loaded hashes
iloveyou         (testuser)
1g 0:00:00:00 DONE ... 
...
[!] Cracked passwords (john --show):
testuser:iloveyou
1 password hash cracked, 0 left
```

> 💡 yescrypt made each guess slow, but `iloveyou` is in rockyou, so it fell
> almost instantly anyway. The lesson: a strong hashing algorithm is no
> substitute for a long, unpredictable password that is **not** in any wordlist.

---

## Pwned by my partner

My partner forked this repo and cracked all 10 of my MD5 hashes with Hashcat (`Recovered: 10/10`).

**Pwned! All 10 password hashes cracked!**

![Pwned](pwned.png)
