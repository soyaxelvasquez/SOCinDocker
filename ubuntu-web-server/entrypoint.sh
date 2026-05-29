#!/bin/bash

echo "Configuring Wazuh Agent on Web Server..."
sed -i 's/<address>.*<\/address>/<address>wazuh.manager<\/address>/g' /var/ossec/etc/ossec.conf

# Add Nginx log monitoring to Wazuh Agent config
cat << EOF >> /var/ossec/etc/ossec.conf

<ossec_config>
  <localfile>
    <log_format>apache</log_format>
    <location>/var/log/nginx/access.log</location>
  </localfile>
  <localfile>
    <log_format>apache</log_format>
    <location>/var/log/nginx/error.log</location>
  </localfile>
</ossec_config>
EOF

echo "Starting Nginx..."
service nginx start || true

echo "Starting Auditd..."
service auditd start || true

echo "Starting Wazuh Agent..."
/var/ossec/bin/wazuh-control start

tail -f /var/log/nginx/access.log -f /var/ossec/logs/ossec.log
