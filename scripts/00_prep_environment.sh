#!/usr/bin/env bash
# Run on BOTH the Manager and Agent VMs before installation.
# Confirms networking and installs the build toolchain OSSEC needs
# to compile from source.
set -euo pipefail

echo "== Network interface check =="
ip a

echo "== Installing build dependencies =="
sudo apt update
sudo apt install build-essential make gcc inotify-tools -y

echo "== Downloading OSSEC HIDS 3.7.0 source =="
wget https://github.com/ossec/ossec-hids/archive/refs/tags/3.7.0.tar.gz
tar -xzf 3.7.0.tar.gz
cd ossec-hids-3.7.0
ls -la

echo "Environment ready. Run install.sh next (see 01_install_manager.sh / 02_install_agent.sh)."
