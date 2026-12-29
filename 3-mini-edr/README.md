# Exercise 3: AV/EDR malware test

## Description

This exercise tests that Microsoft Defender Antivirus detects and handles malware on Windows. It uses the EICAR test string, a harmless standard signature that antivirus products treat as malware.

- `av-test.py` prints the SHA-256 hash of the EICAR string and a VirusTotal link, then writes the string to `Documents\AV-TEST-NOT-DANGEROUS.txt`. After 90 seconds it tries to read the file again to see whether it was changed or blocked.
- `get-telemetry.ps1` shows the 4 latest detection events from the Windows Defender log:
  - **1116**: malware was detected
  - **1117**: Defender took action against it

## How to run

Requires Windows with Microsoft Defender real-time protection turned on, and Python 3.

1. Open PowerShell in the `3-mini-edr` folder.
2. Create the test file:

   ```powershell
   python av-test.py
   ```

3. During the 90 seconds the script waits, right-click `Documents\AV-TEST-NOT-DANGEROUS.txt` and choose **Scan with Microsoft Defender**. If Defender asks what to do with the threat, choose Quarantine. Without the scan, the script may print `Testfile not changed`.

4. When the script has finished, show the Defender events:

   ```powershell
   .\get-telemetry.ps1
   ```

5. Open the VirusTotal link printed by `av-test.py` to look up the hash.

## Result

- Threat name: `Virus:DOS/EICAR_Test_File`
- Action: Quarantine

The file was caught by a manual Defender scan started while `av-test.py` was waiting, not by real-time protection, even though real-time protection was on.

Defender detected the file at 21:07:46 (event 1116) and logged the quarantine at 21:08:33 (event 1117) on 2026-12-28. The severity was Severe, and the operation completed successfully.

I ran the test again on 2026-12-29 to capture the output of `av-test.py`. The file was still there about 25 seconds after the script started, and it was quarantined after a manual scan. The script then printed `Could not read testfile`.

On VirusTotal, 66 of 68 security vendors flagged the file.

SHA-256: `275a021bbfb6489e54d471899f7db9d1663fc695ec2fe2a2c4538aabf651fd0f`

## Screenshot

![Test result](dump.png)
![Event 1117 in Event Viewer](dump2.png)
![av-test.py output](dump3.png)
