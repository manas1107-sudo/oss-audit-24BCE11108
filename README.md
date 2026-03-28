# The Open Source Audit: GLI/Git Capstone Project

**Student Name:** Manas Gursahani  
**Registration Number:** 24BCE11108  
**Chosen Software:** Git (Distributed Version Control System)

---

## Project Overview
This project consists of 5 professional Bash shell scripts designed to audit and explore the "Git" version control system and its surrounding Linux environment. The scripts demonstrate core Linux system administration concepts such as variables, loops, conditionals, and file processing.

---


## Script Descriptions

### 1. [script1_identity.sh](script1_identity.sh)
- **Goal:** System Identity Report.
- **Functionality:** Displays key system information including Linux distribution, kernel version, current user, uptime, and current date/time. It also provides information regarding Git's open-source license (GPL v2).

### 2. [script2_inspector.sh](script2_inspector.sh)
- **Goal:** FOSS Package Inspector.
- **Functionality:** Detects if Git is installed on the system using package managers (`dpkg` or `rpm`) and retrieves its version. It includes a case study of philosophy notes for multiple FOSS packages (Git, Apache httpd, MySQL, and Firefox).

### 3. [script3_auditor.sh](script3_auditor.sh)
- **Goal:** Disk and Permission Auditor.
- **Functionality:** Iterates through a defined set of system and Git-specific directories. It reports the total size, owner, and access permissions for each directory, with error handling for missing paths.

### 4. [script4_logs.sh](script4_logs.sh)
- **Goal:** Log File Analyzer.
- **Functionality:** Analyzes any provided log file (e.g., `/var/log/syslog`) to count occurrences of a specific keyword (defaulting to "error"). It displays the total count and the last 5 entries found in the file.

### 5. [script5_manifesto.sh](script5_manifesto.sh)
- **Goal:** Open Source Manifesto Generator.
- **Functionality:** An interactive script that gathers user opinions on open-source software and freedom.

---

## Project Outputs
The official terminal outputs for each script can be found in the [OUTPUT.md](OUTPUT.md) file. These illustrate the scripts' functionality in a simulated Linux environment.

---

## How to Run on Linux (Ubuntu/Debian/CentOS/RHEL)

1.  **Grant Permissions:** Make all scripts executable using the `chmod` command.
    ```bash
    chmod +x *.sh
    ```

2.  **Execute the Scripts:** Run each script individually from the terminal.
    ```bash
    ./script1_identity.sh
    ./script2_inspector.sh
    ./script3_auditor.sh
    ./script4_logs.sh /path/to/logfile (e.g., /var/log/syslog)
    ./script5_manifesto.sh
    ```

---

## How to Run on Windows

Since these are Bash shell scripts, they require a Linux-like environment to run on Windows. You can use one of the following methods:

### Method 1: WSL (Windows Subsystem for Linux) - Recommended
1.  Install WSL from the Microsoft Store (e.g., Ubuntu).
2.  Open the WSL terminal.
3.  Navigate to the directory containing the scripts.
4.  Run the scripts using the Linux instructions above.

### Method 2: Git Bash
1.  Install [Git for Windows](https://git-scm.com/download/win). This includes **Git Bash**.
2.  Open **Git Bash** in the folder where the scripts are located (Right-click folder -> "Git Bash Here").
3.  Execute the scripts using:
    ```bash
    sh script1_identity.sh
    sh script2_inspector.sh
    # ... and so on
    ```

### Method 3: Docker
If you have Docker Desktop installed, you can run a temporary Linux container:
```bash
docker run -it --rm -v ${PWD}:/app ubuntu bash
cd /app
# Then run the scripts as in Linux
```

---

## Dependencies
- **Bash Shell:** Version 4.0 or higher.
- **Core Utilities:** `grep`, `awk`, `du`, `uname`, `ls`, `cat`, `tail`.
- **Git:** Should be installed locally to see successful results in Script 2 and 3.
