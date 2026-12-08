# CMP-L035 Systems and Network Security Portfolio

Server hardening portfolio for the CMP-L035 module at the University of Roehampton. This repository contains configuration files, scripts and documentation from nine weeks of practical lab work on an Ubuntu 22.04 server.

## Lab Environment

| Machine | Role | OS | Interfaces |
|---------|------|-----|-----------|
| ops-01 | Target server | Ubuntu 22.04.5 LTS | enp0s3 (NAT), enp0s8 (host-only 192.168.17.6), enp0s9 (intnet 192.168.100.10) |
| attacker-01 | Observer/attacker | Kali-based | enp0s8 (intnet 192.168.100.20) |

## Weekly Breakdown

| Week | Topic | Key Files |
|------|-------|-----------|
| 1 | Baseline Security Audit | Lynis scan output |
| 2 | SSH Hardening and Key-Based Authentication | sshd hardening configs, SSH banner |
| 3 | Password Policy and Account Lockout | PAM faillock, pwquality config |
| 4 | Network Reconnaissance and ARP Defence | Nmap results, tcpdump capture notes, static ARP script |
| 5 | TLS Encryption and Secure Web Server | Self-signed cert, Nginx HTTPS config |
| 6 | System Hardening and AppArmor | Lynis before/after, AppArmor profile list |
| 7 | Firewall Configuration with nftables | nftables ruleset |
| 8 | Kernel Hardening and Brute-Force Testing | sysctl hardening, brute-force test log |
| 9 | WireGuard VPN Tunnel | Server and client WireGuard configs |

## Tools Used

- Lynis 3.1.4 (security auditing)
- OpenSSH 8.9 (remote access)
- PAM faillock and libpam-pwquality (account security)
- Nmap 7.80 and tcpdump 4.99 (network analysis)
- Nginx 1.18 with OpenSSL (web server and TLS)
- AppArmor 3.0.4 (mandatory access control)
- nftables 1.0.2 (firewall)
- WireGuard (VPN tunnel)

## Author

Prashanth — MSc student, University of Roehampton
