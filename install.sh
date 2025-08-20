#!/bin/bash
set -e

# Unset environment variables
unset HISTFILE

# Set frontend host and port
HOST="0.0.0.0"
PORT="3443"

# Set license and user information
LICENSE_KEY="YOUR_LICENSE_KEY"
USER_EMAIL="your_email@example.com"
USER_PASSWORD="your_password"

# Set installation directory
INSTALL_DIR="/home/acunetix/acunetix"

# Create user and group
groupadd -r acunetix
useradd -r -g acunetix -d /home/acunetix -s /bin/bash acunetix

# Create installation directory
mkdir -p /home/acunetix
cp -R . /home/acunetix/acunetix
chown -R acunetix:acunetix /home/acunetix

# Change to installation directory
cd /home/acunetix/acunetix

# Run configuration script
./config.sh

# Start Acunetix
/home/acunetix/acunetix/start.sh
