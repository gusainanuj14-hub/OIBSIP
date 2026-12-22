#!/bin/bash
# UFW configuration script
# Oasis Infobyte SIP - Security Analyst - Task 2
# Author: Anuj Gusain
#
# Run on a Kali or Ubuntu VM you own:
#   chmod +x ufw_configuration.sh
#   ./ufw_configuration.sh

# Remove any old rules so we start from a clean state
sudo ufw --force reset

# Default policy: block everything coming in, allow everything going out
sudo ufw default deny incoming
sudo ufw default allow outgoing

# Rule 1: allow SSH (port 22) so remote management still works
sudo ufw allow ssh

# Rule 2: deny HTTP (port 80) - unencrypted web traffic
sudo ufw deny http

# Rule 3: allow HTTPS (port 443) - encrypted web traffic
sudo ufw allow https

# Rule 4: deny all traffic from a sample IP range
# (203.0.113.0/24 is reserved for documentation, safe to use for demos)
sudo ufw deny from 203.0.113.0/24

# Turn the firewall on (non-interactive)
sudo ufw --force enable

# Show the final rules
sudo ufw status verbose
