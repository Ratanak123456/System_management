#!/bin/bash

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Simple header function
show_header() {
    echo "========================================"
    echo "          USER ACCOUNT MANAGER"
    echo "========================================"
    echo ""
}

# CREATE USER (Only useradd command)
create_user() {
    show_header
    echo -e "${GREEN}[ CREATE NEW USER ]${NC}"
    echo "--------------------------------"
    
    read -p "Username: " username
    
    # Check if exists
    if id "$username" &>/dev/null; then
        echo -e "${RED}User '$username' already exists!${NC}"
        read -p "Press Enter to continue..."
        return
    fi
    
    # Simple useradd command
    echo "Creating user '$username'..."
    useradd -m -s /bin/bash "$username"
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✓ User '$username' created successfully!${NC}"
        echo ""
        passwd "$username"
    else
        echo -e "${RED}✗ Failed to create user!${NC}"
    fi
    
    read -p "Press Enter to continue..."
}

# UPDATE USER (Only usermod command)  
update_user() {
    show_header
    echo -e "${YELLOW}[ UPDATE EXISTING USER ]${NC}"
    echo "--------------------------------"
    
    read -p "Username: " username
    
    if ! id "$username" &>/dev/null; then
        echo -e "${RED}User '$username' does not exist!${NC}"
        read -p "Press Enter to continue..."
        return
    fi
    
    echo ""
    echo "Update Options:"
    echo "1. Change password"
    echo "2. Change shell"
    echo "3. Lock account"
    echo "4. Unlock account"
    echo ""
    
    read -p "Choice (1-4): " choice
    
    case $choice in
        1) 
            echo ""
            passwd "$username"
            ;;
        2) 
            echo ""
            read -p "New shell (e.g., /bin/bash): " shell
            usermod -s "$shell" "$username"
            echo -e "${GREEN}✓ Shell updated for '$username'${NC}"
            ;;
        3) 
            usermod -L "$username"
            echo -e "${YELLOW}✓ Account '$username' locked${NC}"
            ;;
        4) 
            usermod -U "$username"
            echo -e "${GREEN}✓ Account '$username' unlocked${NC}"
            ;;
        *) 
            echo -e "${RED}Invalid choice!${NC}"
            ;;
    esac
    
    read -p "Press Enter to continue..."
}

# DELETE USER (Only userdel command)
delete_user() {
    show_header
    echo -e "${RED}[ DELETE USER ACCOUNT ]${NC}"
    echo "--------------------------------"
    
    read -p "Username: " username
    
    if ! id "$username" &>/dev/null; then
        echo -e "${RED}User '$username' does not exist!${NC}"
        read -p "Press Enter to continue..."
        return
    fi
    
    echo -e "${YELLOW}Warning: You are about to delete user '$username'${NC}"
    echo ""
    
    read -p "Remove home directory? (y/n): " remove_home
    
    if [[ $remove_home == "y" ]]; then
        userdel -r "$username"
        echo "Home directory will be removed."
    else
        userdel "$username"
        echo "Home directory will be kept."
    fi
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✓ User '$username' deleted successfully!${NC}"
    else
        echo -e "${RED}✗ Failed to delete user!${NC}"
    fi
    
    read -p "Press Enter to continue..."
}