#!/bin/bash

echo "Configuring Wazuh Agent on Bastion..."
sed -i 's/<address>.*<\/address>/<address>wazuh.manager<\/address>/g' /var/ossec/etc/ossec.conf

echo "Starting SSH server..."
mkdir /var/run/sshd || true
service ssh start || true

echo "Starting Wazuh Agent..."
/var/ossec/bin/wazuh-control start

tail -f /var/ossec/logs/ossec.log
