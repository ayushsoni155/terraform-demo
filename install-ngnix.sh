#!/bin/bash

# Update package list
sudo apt-get update

# Install nginx (fixed typo)
sudo apt install nginx -y

# Start and enable the service
sudo systemctl start nginx
sudo systemctl enable nginx
