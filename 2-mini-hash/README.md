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

## Pwned by my partner

My partner forked this repo and cracked all 10 of my MD5 hashes with Hashcat (`Recovered: 10/10`).

**Pwned! All 10 password hashes cracked!**

![Pwned](pwned.png)
