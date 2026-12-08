#!/bin/bash
# Static ARP entry to defend against ARP spoofing
# Binds attacker-01 MAC to its real IP on the intnet interface

sudo ip neigh replace 192.168.100.20 lladdr 08:00:27:05:51:9A dev enp0s9 nud permanent

# Verify the static entry
ip neigh show dev enp0s9
