#!/bin/bash
# Week 6 — System Hardening and AppArmor on ops-01

# 1. Run Lynis audit to get the current score before changes
sudo lynis audit system --quick 2>/dev/null | tail -5

# 2. Enable and enforce AppArmor profiles
sudo aa-enforce /etc/apparmor.d/*

# 3. Verify AppArmor status showing enforce and complain profiles
sudo aa-status

# 4. Tighten file permissions on sensitive directories
sudo chmod 700 /etc/ssh/sshd_config.d
sudo chmod 600 /etc/security/pwquality.conf

# 5. Remove unnecessary packages
sudo apt autoremove -y

# 6. Re-run Lynis audit to measure improvement
sudo lynis audit system --quick 2>/dev/null | tail -5
