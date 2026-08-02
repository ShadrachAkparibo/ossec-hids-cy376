#!/usr/bin/env bash
# Reproduces the three detection tests from the report (Section 5).
# Run the AGENT-side commands on the Agent VM, and tail alerts.log on
# the MANAGER VM in a separate terminal/session throughout.
set -euo pipefail

AGENT_IP="192.168.10.11"

echo "On the MANAGER, in a separate terminal, run this first and leave it running:"
echo "  sudo tail -f /var/ossec/logs/alerts/alerts.log"
echo ""
read -p "Press Enter once the Manager-side tail is running..." _

echo "== Test 1: Baseline log alerting =="
echo "No action needed -- background service events on the Agent (e.g."
echo "snap.firmware-updater failures) are typically picked up automatically."
echo "Expect Rule 1002 (level 2) alerts to appear on the Manager."
sleep 2

echo ""
echo "== Test 2: File integrity / command audit test =="
echo "Running on this (Agent) host: sudo touch /etc/test_file_for_hids.conf"
sudo touch /etc/test_file_for_hids.conf
echo "On the MANAGER, verify with:"
echo "  sudo grep \"test_file_for_hids\" /var/ossec/logs/alerts/alerts.log"

echo ""
echo "== Test 3: Simulated SSH brute-force attack =="
echo "Run this from ANOTHER host against the Agent (${AGENT_IP}), or from"
echo "the Agent against itself:"
echo "  ssh baduser@${AGENT_IP}"
echo "Enter any wrong password 4-5 times, then check the Manager for:"
echo "  Rule: 5712 (level 10) -> 'SSHD brute force trying to get access to the system.'"
