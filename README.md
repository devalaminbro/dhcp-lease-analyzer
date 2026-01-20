# 🔍 DHCP Lease Analyzer & Reporter

![Language](https://img.shields.io/badge/Language-Bash%20Scripting-green)
![System](https://img.shields.io/badge/System-Linux%20%2F%20ISC--DHCP-orange)
![Function](https://img.shields.io/badge/Function-Network%20Audit-blue)

## 📖 Overview
In large Layer-2 networks, tracking which device is using which IP address is a challenge. The raw `dhcpd.leases` file in Linux is messy and hard to read manually.

This repository contains a **Bash Command-Line Tool** that parses the DHCP lease database and generates a clean, human-readable table of active clients. It is essential for System Admins to detect unauthorized devices (Rogue Clients) on the LAN.

## 🛠 Features
- 📊 **Clean Table Output:** Converts messy log data into columns (IP | MAC | Hostname | Status).
- 🕒 **Active vs. Expired:** Automatically filters out old leases and shows only live connections.
- 🕵️ **MAC Vendor Lookup:** Identifies the device manufacturer (Apple, Dell, TP-Link) via OUI (Optional).
- 💾 **Export to CSV:** Saves the report for auditing.

## ⚙️ How It Works
1.  **Input:** Reads the standard lease file at `/var/lib/dhcp/dhcpd.leases`.
2.  **Processing:** Uses `awk` and `grep` to extract the most recent lease entry for each MAC address.
3.  **Output:** Prints a formatted summary to the terminal.

## 🚀 Usage Guide

### 1. Installation
Clone the repo and make the script executable:
```bash
git clone [https://github.com/devalaminbro/dhcp-lease-analyzer.git](https://github.com/devalaminbro/dhcp-lease-analyzer.git)
cd dhcp-lease-analyzer
chmod +x analyze.sh

2. Run the Analyzer
Simply run the script with root privileges (to read system logs):
sudo ./analyze.sh

3. Example Output
IP Address      MAC Address        Hostname       End Time
192.168.1.10    aa:bb:cc:dd:ee:ff  Admin-PC       2026/01/22 10:00:00
192.168.1.15    11:22:33:44:55:66  iPhone-13      2026/01/22 12:30:00

⚠️ Compatibility
Tested on Ubuntu 20.04/22.04 and CentOS 7 running the standard isc-dhcp-server

Author: Sheikh Alamin Santo
Cloud Infrastructure Specialist & System Administrator
