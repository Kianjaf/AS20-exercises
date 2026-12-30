# 2-mini-hash — Generera och knäck MD5-hashar

En liten övning i lösenordssäkerhet: vi genererar slumpmässiga numeriska
lösenord, hashar dem med MD5 och knäcker sedan hasharna igen med **Hashcat**.

> ⚠️ **Endast i utbildningssyfte.** MD5 är kryptografiskt osäkert och ska
> aldrig användas för att lagra riktiga lösenord. Kör bara mot hashar du
> själv äger.

---

## Filer i mappen

| Fil | Vad den gör |
| --- | --- |
| `safe-hash.py` | Genererar 10 st slumpmässiga 11-siffriga lösenord och skriver ut deras MD5-hashar (en per rad). |
| `my_passwords.txt` | De 10 MD5-hasharna som ska knäckas. |
| `crack-hash.sh` | Kör Hashcat (mask-attack på 11 siffror) och visar de knäckta lösenorden. |
| `pwdned.png` | Skärmdump av de knäckta lösenorden (se nedan). |

---

## Så här gör du

1. **Generera hashar** (valfritt — `my_passwords.txt` finns redan):
   ```bash
   ./safe-hash.py > my_passwords.txt
   ```
2. **Knäck hasharna** med mask-attack (11 siffror):
   ```bash
   ./crack-hash.sh
   ```
3. **Visa de knäckta lösenorden** direkt från Hashcats potfile:
   ```bash
   hashcat -m 0 my_passwords.txt --show --force
   ```
   | Flagga | Betyder |
   | --- | --- |
   | `-m 0` | Hash-typ = MD5 |
   | `--show` | Visa redan knäckta lösenord (hash:lösenord) |
   | `--force` | Ignorera varningar (t.ex. i en VM) |

---

## Resultat

Utskriften från `hashcat -m 0 my_passwords.txt --show --force` — varje rad är
`hash:lösenord`:

![Knäckta lösenord från Hashcat](pwdned.png)

> 💡 Att 11-siffriga lösenord går att knäcka så snabbt visar varför riktiga
> lösenord behöver vara **längre, slumpmässiga och innehålla fler teckentyper**
> än bara siffror — och lagras med en långsam, saltad algoritm (t.ex. bcrypt),
> inte MD5.
