#!/bin/bash

directoryPath="$1"

if [ -z "$directoryPath" ]; then
    echo "No directory path provided. Exiting."
    exit 1
fi

if [ ! -d "$directoryPath" ]; then
    if mkdir -p "$directoryPath"; then
        echo "Directory '$directoryPath' created successfully."
    else
        echo "Error: Failed to create directory '$directoryPath'."
        exit 1
    fi
else
    echo "Directory '$directoryPath' already exists."
fi