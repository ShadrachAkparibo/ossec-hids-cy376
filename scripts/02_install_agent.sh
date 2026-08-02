#!/usr/bin/env bash
# Run on the AGENT VM only, from inside the extracted ossec-hids-3.7.0 dir.
# Replace MANAGER_IP below if your lab uses a different address.
set -euo pipefail

MANAGER_IP="192.168.10.10"

echo "Launching OSSEC installer in AGENT mode."
echo "Answer the prompts as follows (see report Section 4.7 / screenshots s20-s27):"
echo "  Language:                en"
echo "  Installation type:       agent"
echo "  Install path:             /var/ossec (default)"
echo "  Manager IP:               ${MANAGER_IP}"
echo "  Integrity check (syscheck): y"
echo "  Rootkit detection:        y"
echo "  Active response:          y"
echo "  Default log sources:      /var/log/auth.log, /var/log/syslog, /var/log/dpkg.log"
echo ""

sudo ./install.sh

echo "Agent installed. Do NOT start it yet -- register it with the Manager first"
echo "using 03_register_agent.sh, then start with:"
echo "  sudo /var/ossec/bin/ossec-control start"
