#!/bin/bash

###
# This is the entry point for the script
# Jesse Nichols
# 10/28/2025
# CS 462
###

# Print a welcome message
echo "Welcome to Jesse's Audio File Processor!"

# Prompt the user for what they would like to do
echo "Please choose an option:"
echo "1) Rip Audio CD"
echo "2) Convert Audio Files"
while [ "$choice" != "1" ] && [ "$choice" != "2" ]; do
    read -p "Enter your choice (1 or 2): " choice
done

# Call appropriate script
case $choice in
    1)
        ./RipCD.sh
        ;;
    2)
        ./ConvertAudio.sh
        ;;
esac

# End of Main.sh