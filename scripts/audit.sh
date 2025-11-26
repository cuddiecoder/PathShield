#!/bin/bash
# PathShield – Linux Environment Variable Auditing & Hardening Toolkit
# Author: Coder
# Version: 1.0

TIMESTAMP=$(date +"%Y%m%d-%H%M%S")
AUDIT_DIR="$HOME/Cybersec/PathShield/logs"
BACKUP_DIR="$HOME/Cybersec/PathShield/backups/$TIMESTAMP"

mkdir -p "$AUDIT_DIR"
mkdir -p "$BACKUP_DIR"

AUDIT_FILE="$AUDIT_DIR/audit-$TIMESTAMP.txt"

echo "====== PathShield Audit ($TIMESTAMP) ======" | tee -a "$AUDIT_FILE"

# Backup shell configs
echo "[+] Backing up .bashrc, .profile, .bash_profile..." | tee -a "$AUDIT_FILE"
cp ~/.bashrc ~/.profile ~/.bash_profile "$BACKUP_DIR" 2>/dev/null

# Environment Variables
echo -e "\n[+] Environment Variables (env):" | tee -a "$AUDIT_FILE"
env | tee -a "$AUDIT_FILE"

# Shell & local variables
echo -e "\n[+] Shell Variables (set):" | tee -a "$AUDIT_FILE"
set | tee -a "$AUDIT_FILE"

# PATH analysis
echo -e "\n[+] Analyzing PATH..." | tee -a "$AUDIT_FILE"
IFS=':' read -ra PATHS <<< "$PATH"
for p in "${PATHS[@]}"; do
    if [[ "$p" == "." ]]; then
        echo "WARNING: '.' found in PATH (security risk)" | tee -a "$AUDIT_FILE"
    elif [[ ! -d "$p" ]]; then
        echo "WARNING: Nonexistent path: $p" | tee -a "$AUDIT_FILE"
    else
        echo "OK: $p" | tee -a "$AUDIT_FILE"
    fi
done

# Custom variable creation
echo -e "\n[+] Creating custom variable MYNEWVARIABLE..." | tee -a "$AUDIT_FILE"
export MYNEWVARIABLE="YourNameHere"
echo "MYNEWVARIABLE=$MYNEWVARIABLE" | tee -a "$AUDIT_FILE"

# Optional PS1 update
echo -e "\n[+] Updating PS1 to 'World's Greatest Hacker:'" | tee -a "$AUDIT_FILE"
export PS1="World's Greatest Hacker: "

echo -e "\n===== AUDIT COMPLETE =====" | tee -a "$AUDIT_FILE"
echo "Log saved to: $AUDIT_FILE"
echo "Backups saved to: $BACKUP_DIR"
