#!/bin/bash

##############################################################################
# Network Port Scanning Script
# Purpose: Automate Nmap TCP SYN scanning of local network
# Usage: ./run_scan.sh [network_range]
# Example: ./run_scan.sh 192.168.1.0/24
##############################################################################

# Color codes for terminal output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Default network range (modify as needed)
NETWORK_RANGE="${1:-10.0.2.0/24}"

# Output file names
TEXT_OUTPUT="scan_results.txt"
XML_OUTPUT="scan_results.xml"
HTML_OUTPUT="scan_results.html"

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}Network Port Scanning Tool${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# Check if Nmap is installed
echo -e "${YELLOW}[*] Checking for Nmap installation...${NC}"
if ! command -v nmap &> /dev/null; then
    echo -e "${RED}[!] Nmap is not installed. Please install it first:${NC}"
    echo -e "${RED}    Ubuntu/Debian: sudo apt-get install nmap${NC}"
    echo -e "${RED}    macOS: brew install nmap${NC}"
    exit 1
fi
echo -e "${GREEN}[+] Nmap found: $(nmap --version | head -n 1)${NC}"
echo ""

# Confirm network range
echo -e "${YELLOW}[*] Target Network Range: ${NETWORK_RANGE}${NC}"
echo -e "${YELLOW}[*] This will scan for open ports on all devices in this range.${NC}"
echo -e "${YELLOW}[?] Continue? (yes/no)${NC}"
read -r response

if [[ ! "$response" =~ ^[Yy][Ee][Ss]$ ]]; then
    echo -e "${RED}[!] Scan cancelled.${NC}"
    exit 1
fi

echo ""
echo -e "${YELLOW}[*] Starting TCP SYN Scan...${NC}"
echo -e "${YELLOW}[*] Saving results to:${NC}"
echo -e "${YELLOW}    - Text: ${TEXT_OUTPUT}${NC}"
echo -e "${YELLOW}    - XML: ${XML_OUTPUT}${NC}"
echo ""

# Run Nmap TCP SYN scan with both text and XML output
sudo nmap -sS -A -O --version-intensity 9 \
    -oN "$TEXT_OUTPUT" \
    -oX "$XML_OUTPUT" \
    "$NETWORK_RANGE"

# Check if scan was successful
if [ $? -eq 0 ]; then
    echo ""
    echo -e "${GREEN}[+] Scan completed successfully!${NC}"
    
    # Convert XML to HTML if xsltproc is available
    echo ""
    echo -e "${YELLOW}[*] Attempting to convert XML to HTML...${NC}"
    if command -v xsltproc &> /dev/null; then
        xsltproc "$XML_OUTPUT" -o "$HTML_OUTPUT" 2>/dev/null
        if [ $? -eq 0 ]; then
            echo -e "${GREEN}[+] HTML report generated: ${HTML_OUTPUT}${NC}"
        else
            echo -e "${YELLOW}[!] HTML conversion failed (check xsltproc installation)${NC}"
        fi
    else
        echo -e "${YELLOW}[!] xsltproc not found. Skipping HTML conversion.${NC}"
        echo -e "${YELLOW}    Install with: sudo apt-get install xsltproc (Ubuntu)${NC}"
    fi
    
    echo ""
    echo -e "${GREEN}========================================${NC}"
    echo -e "${GREEN}Scan Results Summary${NC}"
    echo -e "${GREEN}========================================${NC}"
    
    # Extract and display summary from text output
    echo ""
    echo -e "${BLUE}Active Hosts Found:${NC}"
    grep -c "^Nmap scan report" "$TEXT_OUTPUT"
    
    echo ""
    echo -e "${BLUE}Open Ports by Host:${NC}"
    grep -E "^Nmap scan report for|^PORT.*STATE.*SERVICE" "$TEXT_OUTPUT" | \
        paste - - | sed 's/^Nmap scan report for /  Host: /'
    
    echo ""
    echo -e "${YELLOW}[*] Files saved:${NC}"
    ls -lh "$TEXT_OUTPUT" "$XML_OUTPUT" 2>/dev/null | awk '{print "    " $9 " (" $5 ")"}'
    
else
    echo -e "${RED}[!] Scan failed. Please check permissions and network connectivity.${NC}"
    exit 1
fi

echo ""
echo -e "${BLUE}[*] Next Steps:${NC}"
echo -e "${BLUE}    1. Review ${TEXT_OUTPUT} for detailed results${NC}"
if [ -f "$HTML_OUTPUT" ]; then
    echo -e "${BLUE}    2. Open ${HTML_OUTPUT} in a browser for visual report${NC}"
fi
echo -e "${BLUE}    3. Check SECURITY_ANALYSIS.md for risk assessment${NC}"
echo ""
