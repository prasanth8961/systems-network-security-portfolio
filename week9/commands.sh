#!/bin/bash
# Week 9 — WireGuard VPN Tunnel

# 1. Show WireGuard server config on ops-01
sudo cat /etc/wireguard/wg0.conf

# 2. Show WireGuard client config on attacker-01 (run on attacker-01)
# sudo cat /etc/wireguard/wg0.conf

# 3. Bring up the tunnel on ops-01
sudo wg-quick up wg0
ip addr show wg0

# 4. Bring up the tunnel on attacker-01 (run on attacker-01)
# sudo wg-quick up wg0
# ip addr show wg0

# 5. Test connectivity through the tunnel from attacker-01 (run on attacker-01)
# ping -c 4 10.10.0.1

# 6. Verify peer status and handshake on ops-01
sudo wg show
