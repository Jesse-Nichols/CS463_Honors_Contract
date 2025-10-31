#!/bin/bash

###
# This script converts audio files between different formats
# Jesse Nichols
# 10/28/25
# CS 462
###

###
# Error Codes:
# 0 - Success
# 1 - Source directory does not exist
###


# Print a welcome Message
echo "Welcome to Jesse's Audio File Converter!"

# Prompt the user for input and output formats
while [ "$input_format" != "wav" ] && [ "$input_format" != "flac" ] && [ "$input_format" != "mp3" ]; do
    read -p "Enter the input audio format (accepted formats: wav, flac, and mp3): " input_format
done

while [ "$output_format" != "wav" ] && [ "$output_format" != "flac" ] && [ "$output_format" != "mp3" ]; do
    read -p "Enter the output audio format (accepted formats: wav, flac, and mp3): " output_format
done

# Prompt the user for source directory
read -p "Enter the source directory containing the audio files: " source_dir
if [ ! -d "$source_dir" ]; then
    echo "Source directory does not exist. Exiting."
    exit 1
fi

# Prompt the user for destination directory
read -p "Enter the destination directory for converted audio files: " dest_dir
if [ ! -d "$dest_dir" ]; then
    mkdir $dest_dir
fi

# Convert audio files
for file in "$source_dir"/*."$input_format"; do
    Name=$(basename -s ".$input_format" "$file")
    echo $Name
    ffmpeg -hide_banner -loglevel error -i "$file" "$dest_dir/$Name.$output_format"
done

exit 0