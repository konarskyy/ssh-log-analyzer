# SSH Log Analyzer

Bash script that analyzes SSH authentication logs and detects brute force attacks.

## Features
- Detects failed login attempts per IP
- Detects login attempts on non-existent users
- Brute force alarm (configurable threshold)
- General statistics summary

## Usage
```bash
chmod +x log_analyzer.sh
./log_analyzer.sh
```

## Requirements
- Linux with `/var/log/auth.log`
- OpenSSH server installed

## What I learned
- Bash scripting and control flow
- Log analysis with grep, awk, uniq
- Regex with grep -oP
- How SSH authentication logging works
