#!/bin/bash

set -e

dnf install -y mariadb-server

systemctl enable mariadb
systemctl start mariadb

if command -v firewall-cmd >/dev/null 2>&1; then
  systemctl enable firewalld
  systemctl start firewalld
  firewall-cmd --permanent --add-service=mysql
  firewall-cmd --reload
fi

echo "Database provisioning completed on $(hostname)"
