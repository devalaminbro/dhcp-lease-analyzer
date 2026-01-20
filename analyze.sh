```bash
#!/bin/bash

# ============================================================
# DHCP Lease Analyzer Tool
# Author: Sheikh Alamin Santo
# Description: Parses ISC-DHCP leases file for active clients
# ============================================================

# Path to the DHCP lease file (Default on Debian/Ubuntu)
LEASE_FILE="/var/lib/dhcp/dhcpd.leases"

# Color Codes for formatting
GREEN='\033[0;32m'
CYAN='\033[0;36m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Header
echo -e "${GREEN}============================================================${NC}"
echo -e "${GREEN}   DHCP ACTIVE LEASE REPORT - $(date)${NC}"
echo -e "${GREEN}============================================================${NC}"

# Check if file exists
if [ ! -f "$LEASE_FILE" ]; then
    echo -e "${RED}[Error] Lease file not found at $LEASE_FILE${NC}"
    echo "Please ensure isc-dhcp-server is installed."
    exit 1
fi

# Print Table Header
printf "${CYAN}%-20s %-20s %-25s %-20s${NC}\n" "IP ADDRESS" "MAC ADDRESS" "HOSTNAME" "EXPIRY (UTC)"
echo "----------------------------------------------------------------------------------------"

# -------------------------------------------------------------
# Parsing Logic using AWK
# We assume standard isc-dhcp-server lease format
# -------------------------------------------------------------

awk '
BEGIN {
    # Initialize variables
    RS="}"     # Record Separator (each lease block ends with })
    FS="\n"    # Field Separator (lines)
}
{
    # Extract IP Address (It is usually in the record header, e.g., "lease 192.168.1.10 {")
    for(i=1; i<=NF; i++) {
        if ($i ~ /^lease/) {
            split($i, a, " ")
            ip = a[2]
        }
        # Extract MAC Address
        if ($i ~ /hardware ethernet/) {
            split($i, b, " ")
            mac = b[3]
            sub(";", "", mac) # Remove semicolon
        }
        # Extract Hostname
        if ($i ~ /client-hostname/) {
            split($i, c, " ")
            host = c[2]
            gsub("\"", "", host) # Remove quotes
            sub(";", "", host)
        }
        # Extract End Time
        if ($i ~ /ends/) {
            # Format: ends 4 2026/01/22 10:00:00;
            split($i, d, " ")
            date = d[3]
            time = d[4]
            sub(";", "", time)
            expiry = date " " time
        }
    }

    # Only print if we found an IP (skips empty records)
    if (ip != "") {
        # Default hostname if missing
        if (host == "") host = "(Unknown)"
        
        # Print formatted row
        printf "%-20s %-20s %-25s %-20s\n", ip, mac, host, expiry
        
        # Reset variables for next record
        ip=""; mac=""; host=""; expiry=""
    }
}' "$LEASE_FILE" | sort -u -k1,1  # Sort by IP and remove duplicates (simple logic)

echo "----------------------------------------------------------------------------------------"
echo -e "${GREEN}[+] Analysis Complete.${NC}"
