#!/bin/bash
# Week 3 — Password Policy and Account Lockout on ops-01

# 1. Install password quality library
sudo apt install -y libpam-pwquality

# 2. Configure password complexity rules
sudo cp pwquality.conf /etc/security/pwquality.conf

# 3. Enable faillock in PAM for brute-force protection
sudo cp common-auth /etc/pam.d/common-auth

# 4. Set up Google Authenticator for MFA demonstration
sudo apt install -y libpam-google-authenticator
google-authenticator --time-based --disallow-reuse --force --rate-limit=3 --rate-time=30 --window-size=3

# 5. Verify faillock configuration is active
sudo faillock --user newadmin

# 6. Test lockout by simulating five failed login attempts
# From attacker-01: ssh newadmin@192.168.100.10 (wrong password x5)
# Then check: sudo faillock --user newadmin
