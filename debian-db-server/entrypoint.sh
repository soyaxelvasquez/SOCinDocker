#!/bin/bash

echo "Configuring Wazuh Agent on DB Server..."
sed -i 's/<address>.*<\/address>/<address>wazuh.manager<\/address>/g' /var/ossec/etc/ossec.conf

# Create a mock DB credentials configuration file to monitor
mkdir -p /etc/mysql
cat << EOF > /etc/mysql/my.cnf
[client]
user=dbadmin
password=SuperSecurePassword123!
host=localhost
EOF

# Ensure FIM monitors /etc/mysql/my.cnf
cat << EOF >> /var/ossec/etc/ossec.conf

<ossec_config>
  <syscheck>
    <directories check_all="yes" realtime="yes">/etc/mysql</directories>
  </syscheck>
</ossec_config>
EOF

echo "Starting Auditd..."
service auditd start || true

echo "Starting Wazuh Agent..."
/var/ossec/bin/wazuh-control start

tail -f /var/ossec/logs/ossec.log
