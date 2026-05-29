#!/bin/bash

# Create simulated user directories
mkdir -p /home/user/Documents
mkdir -p /home/user/Downloads

echo "Starting user behavior simulation..."

while true; do
    # 1. Simular navegación web interna y externa
    echo "[User] Browsing intranet Nginx..."
    curl -s -o /dev/null "http://ubuntu-web-server/"
    
    echo "[User] Browsing external search page..."
    curl -s -o /dev/null "https://www.wikipedia.org"
    
    # 2. Simular creación y edición de documentos de oficina
    DOC_NAME="/home/user/Documents/report_$(date +%F).txt"
    echo "[User] Modifying document: $DOC_NAME"
    echo "Report generated on $(date). Everything looks good." >> "$DOC_NAME"
    
    # 3. Consultar estado local (tareas normales del sistema)
    echo "[User] Checking disk space..."
    df -h > /dev/null
    
    # Random sleep between 10 and 30 seconds to simulate realistic timing
    SLEEP_TIME=$(( (RANDOM % 20) + 10 ))
    sleep $SLEEP_TIME
done
