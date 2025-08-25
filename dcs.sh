#!/bin/zsh

# Check if running in zsh
if [ -z "$ZSH_VERSION" ]; then
    echo "Error: This script must be run with zsh."
    exit 1
fi

# Store the original directory to allow returning if needed
original_dir=$(pwd)

# Prompt for the initial directory name
echo -n "Enter the name for the main directory: "
read main_dir

# Check if input is empty
if [ -z "$main_dir" ]; then
    echo "Error: Directory name cannot be empty."
    exit 1
fi

# Create the main directory
mkdir -p "$main_dir" || { echo "Error: Failed to create directory '$main_dir'"; exit 1; }
cd "$main_dir" || { echo "Error: Failed to enter directory '$main_dir'"; exit 1; }
echo "Created and entered directory: $main_dir"

# Loop to ask for subdirectories
while true; do
    echo -n "Do you want to create a subdirectory? (yes/no): "
    read answer
    # Convert answer to lowercase for case-insensitive comparison
    answer=$(echo "$answer" | tr '[:upper:]' '[:lower:]')

    if [ "$answer" = "yes" ] || [ "$answer" = "y" ]; then
        echo -n "Enter the name for the subdirectory: "
        read sub_dir
        # Check if subdirectory name is empty
        if [ -z "$sub_dir" ]; then
            echo "Error: Subdirectory name cannot be empty."
            continue
        fi
        mkdir -p "$sub_dir" || { echo "Error: Failed to create subdirectory '$sub_dir'"; exit 1; }
        cd "$sub_dir" || { echo "Error: Failed to enter subdirectory '$sub_dir'"; exit 1; }
        echo "Created and entered subdirectory: $sub_dir"
    elif [ "$answer" = "no" ] || [ "$answer" = "n" ]; then
        echo "Finished creating directories. Current directory: $(pwd)"
        break
    else
        echo "Please enter 'yes' or 'no'."
    fi
done

