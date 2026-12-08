#!/bin/bash
# Week 7 — Firewall Configuration with nftables on ops-01

# 1. Install and enable nftables
sudo apt install -y nftables
sudo systemctl enable nftables

# 2. Deploy the firewall ruleset
sudo cp nftables.conf /etc/nftables.conf
sudo nft -f /etc/nftables.conf

# 3. List the active ruleset
sudo nft list ruleset

# 4. Run Nmap from attacker-01 to verify blocked ports (run on attacker-01)
# nmap -sT 192.168.100.10

# 5. Test ICMP ping from attacker-01 to confirm it is allowed (run on attacker-01)
# ping -c 4 192.168.100.10

# 6. Persist the rules across reboots
sudo systemctl restart nftables
sudo nft list ruleset
