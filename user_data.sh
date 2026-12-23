#!/bin/bash

# Update Ubuntu packages
apt-get update -y
apt-get upgrade -y

# Install Nginx
apt-get install nginx -y

# Start Nginx
systemctl start nginx

# Enable Nginx to start after reboot
systemctl enable nginx

# Create a simple museum landing page
cat <<'EOF' > /var/www/html/index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>The Heritage & Legacy Museum</title>
</head>
<body>
    <h1>Welcome to The Heritage & Legacy Museum</h1>
    <p>Preserving history. Celebrating culture. Inspiring generations.</p>
</body>
</html>
EOF
