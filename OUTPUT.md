# Git Audit: Official Project Outputs

This document contains the official terminal outputs for the Git Audit Capstone Project. These results were generated using the `launcher.sh` simulation environment.

## 1. System Identity Report
**Script:** `script1_identity.sh`
```text
==========================================================
          SYSTEM IDENTITY AND AUDIT REPORT                
==========================================================
Linux Distribution: Ubuntu 22.04.3 LTS
Kernel Version:    5.15.0-101-generic
Current User:      gaurav
Home Directory:    /home/gaurav
System Uptime:     up 2 days, 4 hours, 12 minutes (simulated)
Current Date/Time: 2026-03-28 13:05:22
----------------------------------------------------------
NOTE: This audit focuses on 'Git', an open-source tool.
Git is licensed under the GNU General Public License version 2.0.
This license ensures the software remains free and open for everyone.
==========================================================
```

## 2. FOSS Package Inspector
**Script:** `script2_inspector.sh`
```text
==========================================================
          FOSS PACKAGE INSPECTOR: GIT AUDIT               
==========================================================
Git is INSTALLED (detected via command path).
git version 2.52.0.windows.1
----------------------------------------------------------
        OPEN SOURCE PACKAGE PHILOSOPHIES                  
----------------------------------------------------------
- git: Distributed version control designed for speed and data integrity.
- httpd: The Apache server, a cornerstone of the world wide web's growth.
- mysql: The world's most popular open-source relational database.
- firefox: A browser committed to privacy and keeping the web open/accessible.
==========================================================
```

## 3. Disk and Permission Auditor
**Script:** `script3_auditor.sh`
```text
==========================================================
          DISK AND PERMISSION AUDIT REPORT                
==========================================================
Directory Path            Size       Owner      Permissions    
----------------------------------------------------------
./mock_root/etc           4.0K       gaurav     drwxr-xr-x     
./mock_root/var/log       8.0K       gaurav     drwxr-xr-x     
./mock_root/home          4.0K       gaurav     drwxr-xr-x     
./mock_root/usr/bin       4.0K       gaurav     drwxr-xr-x     
./mock_root/tmp           4.0K       gaurav     drwxrwxrwt     
./mock_root/usr/share/doc/git 12K    gaurav     drwxr-xr-x     
/c/Users/tujek/.config/git N/A        System     Directory Missing
==========================================================
```

## 4. Log File Analyzer
**Script:** `script4_logs.sh`
```text
==========================================================
          LOG ANALYZER: SEARCHING 'error'            
==========================================================
Total occurrences of 'error' in ./mock_root/var/log/syslog: 5
----------------------------------------------------------
        LAST 5 MATCHING ENTRIES IN THE LOG                
----------------------------------------------------------
Mar 28 09:20:45 server git-daemon[5521]: error: Could not read from remote repository.
Mar 28 10:05:12 server systemd[1]: [error] Failed to start Daily Cleanup Service.
Mar 28 10:30:00 server git[6102]: error: Peer's certificate issuer has been marked as not trusted by the user.
Mar 28 12:45:01 server git[7800]: error: could not lock config file .git/config: Permission denied
Mar 28 12:55:10 server auth: [error] Authentication failure for user manas from 10.0.0.5
==========================================================
```

## 5. Open Source Manifesto Generator
**Script:** `script5_manifesto.sh`
```text
----------------------------------------------------------
        YOUR PERSONALIZED MANIFESTO                       
----------------------------------------------------------
On Sat Mar 28 13:05:31 IST 2026, I, gaurav, declare that open source is vital. 
I regularly rely on tools like Git because Transparency and shared progress. 
My vision for the future of software involves building A global AI collaborator, 
ensuring that code remains a transparent and shared human resource.
----------------------------------------------------------
SUCCESS: Your manifesto has been saved to: manifesto_gaurav.txt
==========================================================
```
