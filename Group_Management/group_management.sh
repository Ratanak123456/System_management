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
    echo "║         Group Management             ║"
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

# Group Management Menu
group_management_menu() {
    while true; do
        display_header
        echo -e "${GREEN}Group Management${NC}"
        echo "══════════════════════════════════════"
        echo "1. Create Group"
        echo "2. Update Group"
        echo "3. Delete Group"
        echo "4. Add User to Group"
        echo "5. Remove User from Group"
        echo "6. List Groups"
        echo "7. Back to Main Menu"
        echo ""
        read -p "[+] Insert option: " group_choice

        case $group_choice in
            1)
                # Source and call create_group function
                source "$SCRIPT_DIR/group_operations.sh"
                create_group
                ;;
            2)
                # Source and call update_group function
                source "$SCRIPT_DIR/group_operations.sh"
                update_group
                ;;
            3)
                # Source and call delete_group function
                source "$SCRIPT_DIR/group_operations.sh"
                delete_group
                ;;
            4)
                # Source and call add_user_to_group function
                source "$SCRIPT_DIR/group_membership.sh"
                add_user_to_group
                ;;
            5)
                # Source and call remove_user_from_group function
                source "$SCRIPT_DIR/group_membership.sh"
                remove_user_from_group
                ;;
            6)
                # Source and call list_groups function
                source "$SCRIPT_DIR/group_view.sh"
                list_groups
                ;;
            7)
                break
                ;;
            *)
                echo -e "${RED}Invalid option. Please try again.${NC}"
                sleep 2
                ;;
        esac
    done
}

# Execute group management menu
group_management_menu