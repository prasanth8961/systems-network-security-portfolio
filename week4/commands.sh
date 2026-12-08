#!/bin/bash
# Week 4 — Network Reconnaissance and ARP Defence

# 1. Display all network interfaces on ops-01
ip -br addr show

# 2. Run Nmap service scan from attacker-01 against ops-01 (run on attacker-01)
# nmap -sV 192.168.100.10

# 3. Capture traffic on the internal network interface (ops-01)
sudo tcpdump -i enp0s9 -c 50 -w ~/intnet-capture.pcap

# 4. Launch ARP spoof from attacker-01 (run on attacker-01)
# sudo arpspoof -i enp0s8 -t 192.168.100.10 192.168.100.1

# 5. Set a static ARP entry as a defence on ops-01
sudo ip neigh replace 192.168.100.20 lladdr 08:00:27:05:51:9A dev enp0s9 nud permanent

# 6. Confirm the static ARP entry is in place
ip neigh show dev enp0s9
