#!/bin/bash

# Update system and install Nginx
sudo apt update && sudo apt upgrade -y
sudo apt install -y nginx

# Start and check Nginx (works without systemd)
sudo service nginx start
sudo service nginx status

# Back up the default web directory
sudo cp -r /var/www/html ~/html_backup

# Remove the default Nginx welcome file so your index.html loads
sudo rm -f /var/www/html/index.nginx-debian.html

# Write your custom HTML to index.html
cat << 'EOF' | sudo tee /var/www/html/index.html > /dev/null
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>My Nginx Server</title>
</head>
<body>
  <h1>welcome to Nginx webserver</h1>
</body>
</html>
EOF
