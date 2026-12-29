import platform
from pathlib import Path
import hashlib
import time
system = platform.system()

if system == "Windows":
    # Fortsätt med Windows-specifik kod
    print("Windows upptäckt. Scriptet fortsätter..")

elif system == "Linux":
    print("Linux upptäckt. Detta script är avsett för Windows.")
    exit()

elif system == "Darwin":
    print("macOS upptäckt. Detta script är avsett för Windows.")
    exit()

else:
    print(f"Okänt operativsystem ({system}). Detta script är avsett för Windows. Avbryter körning.")
    exit()



# Skriv AV test signaturen baserad på EICAR-testfil, innehållet är helt ofarligt och kommer inte att skada systemet.


    
        
# Använd raw string (r"...") så att \P bevaras exakt byte för byte
eicar_str = r"X5O!P%@AP[4\PZX54(P^)7CC)7}$EICAR-STANDARD-ANTIVIRUS-TEST-FILE!$H+H*"

# Beräkna SHA-256 IOC och skriv ut en klickbar länk till VirusTotal
sha256_hash = hashlib.sha256(eicar_str.encode("utf-8")).hexdigest()
print(f"[*] EICAR SHA-256 : {sha256_hash}")
print(f"[*] VirusTotal    : https://www.virustotal.com/gui/file/{sha256_hash}")



testFile = eicar_str
testFile_path = Path.home () / "Documents" / "AV-TEST-NOT-DANGEROUS.txt"

with open (testFile_path, "w") as f:
    f.write(testFile)
print(f"File created: {testFile_path}")



time.sleep(90)
try: 
        with open(testFile_path, "r") as f:
             content = f.read()

        if content == testFile:
            print ("Testfile not changed")
        else:
           print ("Testfile was changed ")

except Exception as e: print (f"Could not read testfile {e}")