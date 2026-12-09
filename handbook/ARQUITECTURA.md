# Arquitectura · SOCinDocker

## Objetivo
Laboratorio de Security Operations Center (SOC) levantado con Docker Compose para entrenar detección, respuesta a incidentes y análisis forense: una pila de herramientas de seguridad más una pequeña red de equipos simulados que generan actividad y son monitoreados.

## Stack
- Docker Compose (`docker-compose.yml`), redes `soc-network` y `endpoint-network`.
- SIEM/EDR: Wazuh 4.7.2 (indexer, manager, dashboard) y Velociraptor.
- Casos y análisis: TheHive 5.2 (con PostgreSQL y Elasticsearch 7.17) y Cortex 3.1.8 con analizadores.
- Automatización y emulación: n8n (SOAR) y MITRE Caldera.
- Panel de entrada: Homepage (gethomepage) con su configuración en `homepage/config/`.
- Equipos simulados construidos con Dockerfile propio (Debian 11 y Ubuntu 22.04) con agente Wazuh.

## Estructura
```
docker-compose.yml        todos los servicios, volúmenes con nombre y límites de memoria
bastion-node/             Debian + agente Wazuh + SSH (nodo bastión)
debian-db-server/         Debian + agente Wazuh (servidor de base de datos simulado)
ubuntu-web-server/        Ubuntu 22.04 + agente Wazuh (servidor web Nginx simulado)
user-pc-simulation/       Debian + agente Wazuh; user_behavior.sh simula navegación y edición de documentos
thehive/application.conf  configuración de TheHive
cortex/application.conf   configuración de Cortex;  cortex/Cortex-Analyzers = analizadores (submódulo git)
homepage/config/          servicios, widgets, ajustes y estilos del panel
handbook/                 DECISIONES y LECCIONES (vacíos)
```

## Flujo de datos
```
user-pc-simulation --tráfico--> ubuntu-web-server / debian-db-server / bastion-node
        |  agentes Wazuh (1514/1515)
        v
wazuh.manager --> wazuh.indexer --> wazuh.dashboard (SIEM, alertas)
        alertas --> n8n (SOAR) --> TheHive (casos) <--> Cortex (enriquecimiento)
Velociraptor (forense) y Caldera (emulación de adversario) actúan sobre los equipos simulados
Homepage (puerto 8080) enlaza a todas las consolas
```
Los puertos publicados incluyen Wazuh (1514, 1515, 514), dashboard (4433), TheHive (9000), Cortex (9001), n8n (5678), Velociraptor (8889, 8001), Caldera (8888) y Homepage (8080).

## Cómo se ejecuta
```bash
docker-compose up -d      # despliega todo el SOC (README del vault)
```
- Probar: no hay pruebas automatizadas.
- Credenciales: el compose trae valores de laboratorio en variables de entorno; no replicarlos fuera del lab.
- Requisitos de RAM altos (Elasticsearch 1,5 GB, Wazuh indexer, etc.); por confirmar el mínimo recomendado.

## Estado
- Definida la pila completa y los cuatro equipos simulados; falta confirmar qué integraciones (Wazuh → n8n → TheHive/Cortex) están realmente cableadas.
- README mínimo («Mount SOC labo on Docker»); sin handbook poblado.
- Último movimiento real: 2026-09-20 (adopción del flujo ClaudIO, hito v1.0.0); lo anterior, 2026-05-29 (configuración inicial del lab).
