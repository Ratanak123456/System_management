#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to add user to group
add_user_to_group() {
    display_header
    echo -e "${GREEN}Add User to Group${NC}"
    echo "══════════════════════════════════════"
    read -p "Enter username: " username
    read -p "Enter group name: " groupname
    
    if ! id "$username" &>/dev/null; then
        echo -e "${RED}User $username does not exist!${NC}"
        read -p "Press Enter to continue..."
        return
    fi
    
    if ! grep -q "^$groupname:" /etc/group; then
        echo -e "${RED}Group $groupname does not exist!${NC}"
        read -p "Press Enter to continue..."
        return
    fi
    
    usermod -a -G "$groupname" "$username"
    
    if [[ $? -eq 0 ]]; then
        echo -e "${GREEN}User $username added to group $groupname successfully!${NC}"
        
        # Verify the addition
        echo -e "\n${YELLOW}Verification:${NC}"
        groups "$username"
    else
        echo -e "${RED}Failed to add user to group${NC}"
    fi
    
    read -p "Press Enter to continue..."
}

# Function to remove user from group
remove_user_from_group() {
    display_header
    echo -e "${GREEN}Remove User from Group${NC}"
    echo "══════════════════════════════════════"
    read -p "Enter username: " username
    read -p "Enter group name: " groupname
    
    if ! id "$username" &>/dev/null; then
        echo -e "${RED}User $username does not exist!${NC}"
        read -p "Press Enter to continue..."
        return
    fi
    
    if ! grep -q "^$groupname:" /etc/group; then
        echo -e "${RED}Group $groupname does not exist!${NC}"
        read -p "Press Enter to continue..."
        return
    fi
    
    # Check if user is in the group
    if groups "$username" | grep -q "\b$groupname\b"; then
        gpasswd -d "$username" "$groupname"
        echo -e "${GREEN}User $username removed from group $groupname successfully!${NC}"
    else
        echo -e "${YELLOW}User $username is not a member of group $groupname${NC}"
    fi
    
    read -p "Press Enter to continue..."
}