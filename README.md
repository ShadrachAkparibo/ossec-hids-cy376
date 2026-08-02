# Building a Host-Based Intrusion Detection System (HIDS) with OSSEC

**Course:** CY 376 — Network Monitoring, Security and Auditing
**Track:** Blue Team
**Author:** Akparibo Shadrach
**Index Number:** FCM.41.018.031.23
**Institution:** University of Mines and Technology (UMaT), Tarkwa

## Summary

This project deploys OSSEC HIDS 3.7.0 from source across a two-node lab: a
dedicated **Manager** and a monitored **Agent**, running on isolated Ubuntu
VMs in VirtualBox. It covers the full build-from-source install on both
nodes, agent registration via encrypted key exchange, file integrity and
log-collection configuration, and three detection tests — a baseline log
check, a privileged file-change/command audit test, and a simulated SSH
brute-force attack (MITRE ATT&CK T1110) — used to confirm the deployment
actually detects activity rather than just running.

A real configuration issue was found and resolved during deployment: the
`ossec-remoted` process silently failed to start despite the installer
reporting success. That finding, its resolution, and its implications are
documented in the full report.

The full write-up, including a literature/tooling review, methodology
diagram, results, and analysis/recommendations, is in
[`docs/report/OSSEC_HIDS_Report_CY376.pdf`](docs/report/OSSEC_HIDS_Report_CY376.pdf).

## Tools Used

- **OSSEC HIDS 3.7.0** — host-based intrusion detection (manager/agent)
- **VirtualBox** — VM hypervisor for the two-node lab
- **Ubuntu Server** — OS for both Manager and Agent VMs
- **LaTeX (TeX Live)** — report typesetting
- **PyMuPDF** — asset extraction for the report title page

## Repository Structure

```
.
├── configs/          # OSSEC configuration excerpts (manager + agent)
├── scripts/          # Commands run at each stage, as reproducible shell scripts
├── docs/
│   └── report/       # Final report (PDF + LaTeX source)
├── evidence/
│   ├── screenshots/  # All screenshots referenced in the report, numbered s1–s36
│   └── logs/         # Raw alert log excerpts from detection testing
└── README.md
```

## How to Reproduce

1. Provision two Ubuntu VMs on a shared internal/host-only VirtualBox network.
2. Run [`scripts/00_prep_environment.sh`](scripts/00_prep_environment.sh) on both VMs to install build dependencies.
3. Run [`scripts/01_install_manager.sh`](scripts/01_install_manager.sh) on the Manager VM.
4. Run [`scripts/02_install_agent.sh`](scripts/02_install_agent.sh) on the Agent VM, pointing it at the Manager's IP.
5. Run [`scripts/03_register_agent.sh`](scripts/03_register_agent.sh) to walk through the key-exchange steps on both hosts.
6. Run [`scripts/04_detection_tests.sh`](scripts/04_detection_tests.sh) to reproduce the baseline, audit, and brute-force detection tests.
7. Compare your `alerts.log` output against [`evidence/logs/`](evidence/logs/).

See the full report for annotated screenshots of every step and a discussion of results.

## Key Screenshots

A full numbered set is in [`evidence/screenshots/`](evidence/screenshots/). Highlights:

- [`s19.png`](evidence/screenshots/s19.png) — `ossec-remoted` failure discovered
- [`s36.png`](evidence/screenshots/s36.png) — `ossec-remoted` failure resolved
- [`s30.png`](evidence/screenshots/s30.png) — Agent confirmed `Active` on the Manager
- [`s35.png`](evidence/screenshots/s35.png) — SSH brute-force attack detected (Rule 5712, level 10)

## Notes

- All IP addresses, hostnames, and log data in this repository are from an
  isolated lab environment. No real production systems or third-party data
  were used at any point.
- This is coursework for CY 376 and is not intended for use outside the lab
  environment it was built in.
