#!/usr/bin/env bash
# Run on the MANAGER VM only, from inside the extracted ossec-hids-3.7.0 dir.
# This installer is interactive -- the answers given during this lab are
# noted alongside each prompt below for reproducibility.
set -euo pipefail

echo "Launching OSSEC installer in SERVER mode."
echo "Answer the prompts as follows (see report Section 4.5 / screenshots s7-s17):"
echo "  Language:                en"
echo "  Installation type:       server"
echo "  Install path:             /var/ossec (default)"
echo "  Email notification:       n"
echo "  Integrity check (syscheck): y"
echo "  Rootkit detection:        y"
echo "  Active response:          y"
echo "  firewall-drop response:   y"
echo "  Additional whitelist IPs: n"
echo "  Remote syslog (UDP 514):  y"
echo ""

sudo ./install.sh

echo "== Starting OSSEC =="
sudo /var/ossec/bin/ossec-control start

echo "== Verifying all processes are up =="
sudo /var/ossec/bin/ossec-control status
echo ""
echo "IMPORTANT: verify 'ossec-remoted is running...' explicitly appears above."
echo "In this lab, ossec-remoted silently failed on first start -- if that"
echo "happens, run: sudo /var/ossec/bin/ossec-control restart"
echo "then re-check status before moving on to agent registration."
