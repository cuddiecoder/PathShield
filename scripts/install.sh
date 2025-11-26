#!/bin/bash
# PathShield Installer
mkdir -p "$HOME/PathShield/logs"
mkdir -p "$HOME/PathShield/backups"
chmod +x "$HOME/PathShield/scripts/audit.sh"
echo "Installation complete. Run audit.sh via: $HOME/PathShield/scripts/audit.sh"
