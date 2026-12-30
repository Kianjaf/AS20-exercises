# AS20: Security exercises

Three small exercises in IT security: system reconnaissance, password cracking and malware detection. Each folder has its own README with instructions and results.

## Exercises

| Folder | Description |
| --- | --- |
| [1-mini-linux](1-mini-linux/) | Bash script that collects system, hardware, network, user and security information from a Linux machine. |
| [2-mini-hash](2-mini-hash/) | Generates random 11-digit passwords, hashes them with MD5 and cracks them with Hashcat. |
| [3-mini-edr](3-mini-edr/) | Tests that Microsoft Defender detects the harmless EICAR test file, and reads the detection events from the log. |

## Password policy

Exercise 2 shows why this matters: 11 digits give only 10^11 combinations, and MD5 is so fast that all of them can be tested.

**For users**

- Use at least 15 characters, for example a passphrase of several random words.
- Never use only digits, or personal information such as names and dates.
- Use a unique password for every account, stored in a password manager.
- Turn on multi-factor authentication (MFA) wherever it is available.
- Change a password immediately if it may have leaked.

**For systems that store passwords**

- Never store passwords in plain text or with fast hashes such as MD5 or SHA-1.
- Use a slow, salted algorithm such as Argon2id or bcrypt.
- Block common and previously leaked passwords.
- Limit the number of failed login attempts.

## Disclaimer

For educational purposes only. Run the scripts only on systems and hashes you own or have permission to test.
