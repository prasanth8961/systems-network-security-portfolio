#!/bin/bash
# Week 2 — SSH Hardening and Key-Based Authentication on ops-01

# 1. Generate an Ed25519 SSH key pair
ssh-keygen -t ed25519 -C "newadmin@ops-01" -f ~/.ssh/id_ed25519 -N ""

# 2. Set up the login banner
sudo cp ssh-banner.txt /etc/ssh/banner
echo "Banner /etc/ssh/banner" | sudo tee -a /etc/ssh/sshd_config.d/20-hardening.conf

# 3. Deploy the key-only config
sudo cp 10-keys-only.conf /etc/ssh/sshd_config.d/
sudo cp 20-hardening.conf /etc/ssh/sshd_config.d/

# 4. Restart SSH to apply changes
sudo systemctl restart ssh

# 5. Verify SSH service is running with new config
sudo systemctl status ssh --no-pager
sudo sshd -T | grep -E "passwordauth|pubkey|permitroot|maxauth"

# 6. Test key-based login from Windows host
# ssh -i ~/.ssh/id_ed25519 newadmin@192.168.17.6
