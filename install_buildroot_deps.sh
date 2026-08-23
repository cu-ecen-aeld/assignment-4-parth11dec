#!/bin/bash

# Exit immediately if a command fails
set -e

echo "Updating package lists..."
sudo apt-get update

echo "Installing Buildroot prerequisites..."

# Define the list of packages
PACKAGES=(
    sed
    make
    binutils
    build-essential
    diffutils
    gcc
    g++
    bash
    patch
    gzip
    bzip2
    perl
    tar
    cpio
    unzip
    rsync
    file
    bc
    findutils
    gawk
    wget
    debianutils  # Provides 'which' in Debian/Ubuntu
)

# Install all packages non-interactively
sudo apt-get install -y "${PACKAGES[@]}"

echo "All prerequisites have been installed successfully!"
