#!/bin/bash
# Week 8 — Kernel Hardening and Brute-Force Testing on ops-01

# 1. Deploy kernel hardening parameters
sudo cp sysctl-hardening.conf /etc/sysctl.d/99-hardening.conf
sudo sysctl --system

# 2. Verify the applied sysctl values
sysctl net.ipv4.tcp_syncookies net.ipv4.conf.all.rp_filter net.ipv4.ip_forward

# 3. Check AppArmor profiles are in enforce mode
sudo aa-status | head -20

# 4. Run brute-force SSH test from attacker-01 (run on attacker-01)
# ssh newadmin@192.168.100.10   (enter wrong password 5 times)

# 5. Verify account lockout on ops-01
sudo faillock --user newadmin

# 6. Reset the lockout after testing
sudo faillock --user newadmin --reset
