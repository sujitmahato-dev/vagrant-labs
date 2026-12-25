#!/bin/bash

set -e

export DEBIAN_FRONTEND=noninteractive

apt-get update
apt-get install -y nginx

systemctl enable nginx
systemctl start nginx

cat > /var/www/html/index.html <<'HTML'
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8">
    <title>Vagrant Web VM</title>
  </head>
  <body>
    <h1>Vagrant web server is running</h1>
  </body>
</html>
HTML

echo "Web server provisioning completed on $(hostname)"
