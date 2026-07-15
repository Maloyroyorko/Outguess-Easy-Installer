#!/bin/bash
# ==============================================================================
# Script Name : install_outguess.sh
# Purpose     : Installs the Outguess binary on Debian/Kali Linux systems.
# Creator     : Maloy Roy Orko
# ==============================================================================

# Custom Color Palette
RESET="\e[0m"
BOLD="\e[1m"
RED="\e[31m"
GREEN="\e[32m"
YELLOW="\e[33m"
BLUE="\e[34m"
CYAN="\e[36m"

clear

# Responsive Banner Function
print_banner() {
    # Dynamically scale border lines to match current terminal window size
    local term_width
    term_width=$(tput cols 2>/dev/null || echo 80)
    
    local signature="Creator: Maloy Roy Orko"
    local padding=$(( (term_width - ${#signature}) / 2 ))
    local border_line
    border_line=$(printf "%-${term_width}s" "=")
    
    # Clean ASCII header profile
    echo -e "${BLUE}${border_line}${RESET}"
    echo -e "${RED}${BOLD}   ____        _                               "
    echo -e "  / __ \ _   _| |_ __ _ _   _  ___  ___ ___    "
    echo -e " / / _\` | | | | __/ _\` | | | |/ _ \/ __/ __|   "
    echo -e "| | (_| | |_| | || (_| | |_| |  __/\__ \__ \   "
    echo -e " \ \__,_|\__,_|\__\__, |\__,_|\___||___/___/   "
    echo -e "  \____/             |_|                       ${RESET}"
    echo -e "                 ${CYAN}[ Debian Package Deployer ]${RESET}\n"
    printf "%${padding}s${GREEN}${BOLD}%s${RESET}\n" "" "$signature"
    echo -e "${BLUE}${border_line}${RESET}\n"
}

print_banner

echo -e "${CYAN}[+] Spin up sequence initiated by Maloy Roy Orko...${RESET}\n"

# Step 1: Handle system baseline infrastructure updates
echo -e "${YELLOW}[*] Synchronizing apt mirrors & pulling wget downstream...${RESET}"
sudo apt update && sudo apt install wget -y
if [ $? -eq 0 ]; then
    echo -e "${GREEN}[+] Local environment updated safely.${RESET}\n"
else
    echo -e "${RED}[X] Network error: Failed to update local apt database.${RESET}"
    exit 1
fi

# Step 2: Grab the verified pre-compiled package
echo -e "${YELLOW}[*] Downloading rock-solid Outguess 0.4 Debian stable package...${RESET}"
wget -q --show-progress http://ftp.debian.org/debian/pool/main/o/outguess/outguess_0.4-2_amd64.deb
if [ $? -eq 0 ]; then
    echo -e "${GREEN}[+] Binary payload successfully pulled into directory.${RESET}\n"
else
    echo -e "${RED}[X] Connection error: Download link timed out.${RESET}"
    exit 1
fi

# Step 3: Package Deployment 
echo -e "${YELLOW}[*] Passing deb package to system package manager...${RESET}"
sudo apt install ./outguess_0.4-2_amd64.deb -y
if [ $? -eq 0 ]; then
    echo -e "${GREEN}[+] Binary integrated seamlessly into local environment.${RESET}\n"
else
    echo -e "${RED}[X] Structural error: Dependency tree tracking conflict detected.${RESET}"
    exit 1
fi

# Step 4: Cleanup workspace to prevent directory pollution
echo -e "${YELLOW}[*] Scrubbing installation remnants from current path...${RESET}"
rm -f outguess_0.4-2_amd64.deb
echo -e "${GREEN}[+] Workspace clean.${RESET}\n"

# Step 5: Final Sanity Check
echo -e "${CYAN}[*] Running target platform diagnostics...${RESET}"
echo -e "${BLUE}------------------------------------------------------------${RESET}"
if command -v outguess &> /dev/null; then
    echo -e "${GREEN}${BOLD}[V] SUCCESS: Outguess is online and fully responsive!${RESET}"
    echo ""
    outguess -h 2>&1 | head -n 3
else
    echo -e "${RED}${BOLD}[X] FATAL: Installation completed but file not tracked in user PATH.${RESET}"
fi
echo -e "${BLUE}------------------------------------------------------------${RESET}"
