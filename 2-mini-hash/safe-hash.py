#!/usr/bin/env python3
# -*- coding: utf-8 -*-

"""
safe-hash.py
Genererar 10 st slumpmässiga numeriska lösenord (11 siffror) med
kryptografiskt stark slump (secrets) och skriver ut deras MD5-hashar,
en hash per rad.

Lösenorden är medvetet längre än vad CrackStations uppslagstabeller
klarar, men går att knäcka med Hashcat i en VM inom rimlig tid.

OBS: MD5 är kryptografiskt osäkert och används här endast i utbildningssyfte.
"""

import secrets
import hashlib

PWD_LGT = 11   # Lösenordslängd i antal siffror (motstår rainbow tables)
NO_PASS = 10   # Antal lösenord/hashar som ska genereras


def generate_random_number_string(length):
    """Returnerar en slumpmässig siffersträng med given längd (kryptografiskt stark)."""
    return ''.join(secrets.choice("0123456789") for _ in range(length))


def md5_hash(text):
    """Returnerar MD5-hashen av en sträng som hexadecimal sträng."""
    return hashlib.md5(text.encode()).hexdigest()


def main():
    for _ in range(NO_PASS):
        password = generate_random_number_string(PWD_LGT)
        print(md5_hash(password))


if __name__ == "__main__":
    main()
