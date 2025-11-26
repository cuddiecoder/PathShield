# PathShield – Linux Environment Variable Auditing & Hardening Toolkit

[![Status](https://img.shields.io/badge/Status-Active-brightgreen)]
[![Shell](https://img.shields.io/badge/Bash-Script-blue)]
[![Security](https://img.shields.io/badge/Focus-Cybersecurity-critical)]
[![Platform](https://img.shields.io/badge/Platform-Linux-lightgrey)]
[![License](https://img.shields.io/badge/License-MIT-yellow)]

## Overview
PathShield is a Linux toolkit that audits, logs, backs up, and manages environment variables and PATH to improve cybersecurity hygiene.

## Features
- Audit environment variables (`env`) and shell variables (`set`)
- PATH analysis for security risks
- Backup shell config files
- Custom variable creation
- PS1 prompt update
- Timestamped logs

## Installation
```
git clone <your_repo_link>
cd PathShield
bash scripts/install.sh
```

## Usage
```
bash scripts/audit.sh
```

Logs saved to `~/PathShield/logs`, backups to `~/PathShield/backups`.

## License
MIT License
