
#!/bin/bash

echo "===== FILE MANAGER ====="

echo "1. Show current directory"
echo "2. List files"
echo "3. Create a new folder"

read -p "Enter your choice: " choice

case $choice in
    1)
        pwd
        ;;
    2)
        ls -l
        ;;
    3)
        read -p "Enter folder name: " folder
        mkdir -p "$folder"
        echo "Folder created successfully!"
        ;;
    *)
        echo "Invalid choice"
        ;;
esac
