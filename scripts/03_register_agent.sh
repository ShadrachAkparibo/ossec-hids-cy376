#!/usr/bin/env bash
# This is a WALKTHROUGH, not a fully unattended script -- manage_agents is
# interactive by design (it's a manual key exchange). Run each half on the
# host indicated.
#
# See report Section 4.8 / screenshots s28-s30.

cat <<'EOF'
=========================================
STEP A -- On the MANAGER, add the agent and extract its key:
=========================================
  sudo /var/ossec/bin/manage_agents
    A                -> Add an agent
    <name>            -> e.g. agent1
    <agent IP>        -> e.g. 192.168.10.11
    <ID>              -> e.g. 002 (or accept default)
    E                 -> Extract key for an agent
    002               -> the ID you just created
  -> copy the printed key exactly

=========================================
STEP B -- On the AGENT, import that key:
=========================================
  sudo /var/ossec/bin/manage_agents
    I                 -> Import key from the server
    <paste key>       -> paste exactly, no extra spaces/newlines
    y                 -> confirm adding it

  sudo /var/ossec/bin/ossec-control start

=========================================
STEP C -- Back on the MANAGER, confirm the agent is Active:
=========================================
  sudo /var/ossec/bin/agent_control -l

  Expected output includes a line like:
    ID: 002, Name: agent1, IP: 192.168.10.11, Active
EOF
