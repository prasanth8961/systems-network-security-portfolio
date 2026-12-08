#!/bin/bash
# Week 1 — Baseline Security Audit commands run on ops-01

# 1. Install Lynis auditing tool
sudo apt update && sudo apt install -y lynis

# 2. Run the baseline audit
sudo lynis audit system --quick

# 3. Check the initial hardening score
sudo grep "Hardening index" /var/log/lynis.log | tail -1

# 4. Review warnings from the scan
sudo grep "Warning" /var/log/lynis-report.dat

# 5. List suggestions for improvement
sudo grep "suggestion" /var/log/lynis-report.dat | head -20

# 6. Save a copy of the full report
sudo cp /var/log/lynis-report.dat ~/lynis-baseline-report.dat
