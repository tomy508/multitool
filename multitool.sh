#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Banner
echo -e "${GREEN}"
echo "========================================"
echo "        TERMUX MULTI-TOOL SCRIPT       "
echo "========================================"
echo -e "${NC}"

# Function to display menu
show_menu() {
    echo -e "\n${YELLOW}Available Tools:${NC}"
    echo "1. System Information"
    echo "2. Network Scanner"
    echo "3. File Manager"
    echo "4. Package Manager"
    echo "5. Text Editor"
    echo "6. Calculator"
    echo "7. Download Manager"
    echo "8. Security Tools"
    echo "9. Backup Utility"
    echo "10. Exit"
    echo -e "\n${BLUE}Enter your choice (1-10): ${NC}"
}

# Function for system information
system_info() {
    echo -e "\n${GREEN}=== System Information ===${NC}"
    echo "Device: $(uname -n)"
    echo "OS: $(uname -o)"
    echo "Kernel: $(uname -r)"
    echo "Architecture: $(uname -m)"
    echo "CPU: $(cat /proc/cpuinfo | grep 'model name' | head -1 | cut -d':' -f2)"
    echo "Memory: $(free -h | grep Mem: | awk '{print $2}')"
    echo "Storage: $(df -h / | grep / | awk '{print $4}') free"
    echo "Battery: $(termux-battery-status 2>/dev/null | grep percentage | cut -d':' -f2 | tr -d ' ,'}%"
}

# Function for network scanning
network_scan() {
    echo -e "\n${GREEN}=== Network Scanner ===${NC}"
    echo "1. Ping Test"
    echo "2. Port Scanner"
    echo "3. WiFi Information"
    echo "4. Back to Main Menu"
    echo -e "${BLUE}Enter choice: ${NC}"
    read net_choice
    
    case $net_choice in
        1)
            echo -e "${YELLOW}Enter target IP/domain: ${NC}"
            read target
            ping -c 4 $target
            ;;
        2)
            echo -e "${YELLOW}Enter target IP: ${NC}"
            read target
            echo -e "${YELLOW}Enter port range (e.g., 1-1000): ${NC}"
            read ports
            nmap -p $ports $target 2>/dev/null || echo "nmap not installed. Install with: pkg install nmap"
            ;;
        3)
            termux-wifi-connectioninfo
            termux-wifi-scaninfo
            ;;
        4)
            return
            ;;
        *)
            echo -e "${RED}Invalid choice!${NC}"
            ;;
    esac
}

# Function for file management
file_manager() {
    echo -e "\n${GREEN}=== File Manager ===${NC}"
    echo "Current directory: $(pwd)"
    echo "1. List files"
    echo "2. Change directory"
    echo "3. Create directory"
    echo "4. Delete file/directory"
    echo "5. File permissions"
    echo "6. Back to Main Menu"
    echo -e "${BLUE}Enter choice: ${NC}"
    read file_choice
    
    case $file_choice in
        1)
            ls -la
            ;;
        2)
            echo -e "${YELLOW}Enter directory path: ${NC}"
            read dir_path
            cd "$dir_path" 2>/dev/null || echo -e "${RED}Directory not found!${NC}"
            ;;
        3)
            echo -e "${YELLOW}Enter directory name: ${NC}"
            read dir_name
            mkdir "$dir_name"
            ;;
        4)
            echo -e "${YELLOW}Enter file/directory to delete: ${NC}"
            read to_delete
            rm -rf "$to_delete"
            ;;
        5)
            echo -e "${YELLOW}Enter filename: ${NC}"
            read filename
            ls -la "$filename"
            ;;
        6)
            return
            ;;
        *)
            echo -e "${RED}Invalid choice!${NC}"
            ;;
    esac
}

# Function for package management
package_manager() {
    echo -e "\n${GREEN}=== Package Manager ===${NC}"
    echo "1. Update packages"
    echo "2. Install package"
    echo "3. Remove package"
    echo "4. List installed packages"
    echo "5. Search package"
    echo "6. Back to Main Menu"
    echo -e "${BLUE}Enter choice: ${NC}"
    read pkg_choice
    
    case $pkg_choice in
        1)
            pkg update && pkg upgrade
            ;;
        2)
            echo -e "${YELLOW}Enter package name to install: ${NC}"
            read pkg_name
            pkg install "$pkg_name"
            ;;
        3)
            echo -e "${YELLOW}Enter package name to remove: ${NC}"
            read pkg_name
            pkg uninstall "$pkg_name"
            ;;
        4)
            pkg list-installed
            ;;
        5)
            echo -e "${YELLOW}Enter package name to search: ${NC}"
            read pkg_name
            pkg search "$pkg_name"
            ;;
        6)
            return
            ;;
        *)
            echo -e "${RED}Invalid choice!${NC}"
            ;;
    esac
}

# Function for text editing
text_editor() {
    echo -e "\n${GREEN}=== Text Editor ===${NC}"
    echo "1. Create new file"
    echo "2. Edit existing file"
    echo "3. View file"
    echo "4. Back to Main Menu"
    echo -e "${BLUE}Enter choice: ${NC}"
    read edit_choice
    
    case $edit_choice in
        1|2)
            echo -e "${YELLOW}Enter filename: ${NC}"
            read filename
            nano "$filename" 2>/dev/null || vi "$filename" 2>/dev/null || echo -e "${RED}No text editor found. Install nano or vi.${NC}"
            ;;
        3)
            echo -e "${YELLOW}Enter filename: ${NC}"
            read filename
            cat "$filename" 2>/dev/null || echo -e "${RED}File not found!${NC}"
            ;;
        4)
            return
            ;;
        *)
            echo -e "${RED}Invalid choice!${NC}"
            ;;
    esac
}

# Function for calculator
calculator() {
    echo -e "\n${GREEN}=== Calculator ===${NC}"
    echo -e "${YELLOW}Enter mathematical expression (e.g., 2+3, 5*4, 10/2): ${NC}"
    read expression
    result=$(echo "$expression" | bc -l 2>/dev/null)
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}Result: $result${NC}"
    else
        echo -e "${RED}Invalid expression!${NC}"
    fi
}

# Function for download manager
download_manager() {
    echo -e "\n${GREEN}=== Download Manager ===${NC}"
    echo "1. Download file"
    echo "2. Resume download"
    echo "3. Back to Main Menu"
    echo -e "${BLUE}Enter choice: ${NC}"
    read dl_choice
    
    case $dl_choice in
        1)
            echo -e "${YELLOW}Enter URL: ${NC}"
            read url
            echo -e "${YELLOW}Enter filename (optional): ${NC}"
            read filename
            if [ -z "$filename" ]; then
                wget "$url"
            else
                wget -O "$filename" "$url"
            fi
            ;;
        2)
            echo -e "${YELLOW}Enter URL: ${NC}"
            read url
            wget -c "$url"
            ;;
        3)
            return
            ;;
        *)
            echo -e "${RED}Invalid choice!${NC}"
            ;;
    esac
}

# Function for security tools
security_tools() {
    echo -e "\n${GREEN}=== Security Tools ===${NC}"
    echo "1. Generate password"
    echo "2. File encryption"
    echo "3. File decryption"
    echo "4. Hash generator"
    echo "5. Back to Main Menu"
    echo -e "${BLUE}Enter choice: ${NC}"
    read sec_choice
    
    case $sec_choice in
        1)
            echo -e "${YELLOW}Enter password length: ${NC}"
            read length
            openssl rand -base64 48 | cut -c1-$length
            ;;
        2)
            echo -e "${YELLOW}Enter filename to encrypt: ${NC}"
            read filename
            openssl aes-256-cbc -a -salt -in "$filename" -out "$filename.enc"
            ;;
        3)
            echo -e "${YELLOW}Enter filename to decrypt: ${NC}"
            read filename
            openssl aes-256-cbc -d -a -in "$filename" -out "${filename%.enc}"
            ;;
        4)
            echo -e "${YELLOW}Enter filename: ${NC}"
            read filename
            echo "MD5: $(md5sum "$filename" 2>/dev/null | cut -d' ' -f1)"
            echo "SHA256: $(sha256sum "$filename" 2>/dev/null | cut -d' ' -f1)"
            ;;
        5)
            return
            ;;
        *)
            echo -e "${RED}Invalid choice!${NC}"
            ;;
    esac
}

# Function for backup utility
backup_utility() {
    echo -e "\n${GREEN}=== Backup Utility ===${NC}"
    echo "1. Create backup"
    echo "2. Restore backup"
    echo "3. Back to Main Menu"
    echo -e "${BLUE}Enter choice: ${NC}"
    read backup_choice
    
    case $backup_choice in
        1)
            echo -e "${YELLOW}Enter directory to backup: ${NC}"
            read source_dir
            echo -e "${YELLOW}Enter backup filename: ${NC}"
            read backup_file
            tar -czf "$backup_file.tar.gz" "$source_dir"
            echo -e "${GREEN}Backup created: $backup_file.tar.gz${NC}"
            ;;
        2)
            echo -e "${YELLOW}Enter backup file to restore: ${NC}"
            read backup_file
            tar -xzf "$backup_file"
            echo -e "${GREEN}Backup restored!${NC}"
            ;;
        3)
            return
            ;;
        *)
            echo -e "${RED}Invalid choice!${NC}"
            ;;
    esac
}

# Main loop
while true; do
    show_menu
    read choice
    
    case $choice in
        1) system_info ;;
        2) network_scan ;;
        3) file_manager ;;
        4) package_manager ;;
        5) text_editor ;;
        6) calculator ;;
        7) download_manager ;;
        8) security_tools ;;
        9) backup_utility ;;
        10)
            echo -e "${GREEN}Goodbye!${NC}"
            exit 0
            ;;
        *)
            echo -e "${RED}Invalid choice! Please try again.${NC}"
            ;;
    esac
    
    echo -e "\n${YELLOW}Press Enter to continue...${NC}"
    read
    clear
done