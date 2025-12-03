#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to list groups
list_groups() {
    display_header
    echo -e "${GREEN}System Groups${NC}"
    echo "══════════════════════════════════════"
    echo -e "${YELLOW}Group Name\tGID\tMembers${NC}"
    echo "────────────────────────────────────────────"
    
    # List all groups with their GID and members
    getent group | awk -F: '$3 >= 1000 || $3 == 0 { 
        members = ($4 == "" ? "none" : $4);
        printf "%-12s\t%-6s\t%s\n", $1, $3, members
    }' | sort -n -k2
    
    echo ""
    read -p "Press Enter to continue..."
}
