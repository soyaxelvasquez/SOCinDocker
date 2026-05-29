#!/bin/bash

echo "Configuring Wazuh Agent on User PC..."
sed -i 's/<address>.*<\/address>/<address>wazuh.manager<\/address>/g' /var/ossec/etc/ossec.conf

# Start Wazuh Agent
/var/ossec/bin/wazuh-control start

# Start user behavior simulator in background
/user_behavior.sh &

# Keep tailing logs to keep container alive
tail -f /var/ossec/logs/ossec.log
