#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Function to display header
display_header() {
    clear
    echo -e "${BLUE}"
    echo "╔══════════════════════════════════════╗"
    echo "║         User Management              ║"
    echo "╚══════════════════════════════════════╝"
    echo -e "${NC}"
}

# Function to source and run other scripts
run_script() {
    local script_name="$1"
    local script_path="$SCRIPT_DIR/$script_name"
    
    if [[ -f "$script_path" ]]; then
        source "$script_path"
    else
        echo -e "${RED}Error: Script $script_name not found!${NC}"
        read -p "Press Enter to continue..."
    fi
}

# User Management Menu
user_management_menu() {
    while true; do
        display_header
        echo -e "${GREEN}User Management${NC}"
        echo "══════════════════════════════════════"
        echo "1. Create User"
        echo "2. Update User"
        echo "3. Delete User"
        echo "4. List Users"
        echo "5. Show User Details"
        echo "6. Back to Main Menu"
        echo ""
        read -p "[+] Insert option: " user_choice

        case $user_choice in
            1)
                # Source and call create_user function
                source "$SCRIPT_DIR/user_operations.sh"
                create_user
                ;;
            2)
                # Source and call update_user function
                source "$SCRIPT_DIR/user_operations.sh"
                update_user
                ;;
            3)
                # Source and call delete_user function
                source "$SCRIPT_DIR/user_operations.sh"
                delete_user
                ;;
            4)
                # Source and call list_users function
                source "$SCRIPT_DIR/user_view.sh"
                list_users
                ;;
            5)
                # Source and call show_user_details function
                source "$SCRIPT_DIR/user_view.sh"
                show_user_details
                ;;
            6)
                break
                ;;
            *)
                echo -e "${RED}Invalid option. Please try again.${NC}"
                sleep 2
                ;;
        esac
    done
}

# Execute user management menu
user_management_menu