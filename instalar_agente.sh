#!/bin/bash

echo "=========================================="
echo "Instalando GLPI Agent desde GitHub..."
echo "=========================================="

# 1. Descargar el agente oficial (versión 1.17)
echo "[1/4] Descargando paquete .deb..."
wget -qO /tmp/glpi-agent.deb https://github.com/glpi-project/glpi-agent/releases/download/1.17/glpi-agent_1.17-1_all.deb
# 2. Instalar el paquete silenciosamente
echo "[2/4] Instalando el agente..."
dpkg -i /tmp/glpi-agent.deb > /dev/null 2>&1
apt-get install -f -y > /dev/null 2>&1

echo "[3/4] Configurando la conexión con el servidor GLPI..."
echo "server = http://192.168.201.151/front/inventory.php" > /etc/glpi-agent/conf.d/server.cfg
echo "tag = ASIR" >> /etc/glpi-agent/conf.d/server.cfg

echo "[4/4] Forzando el envío del inventario..."
systemctl restart glpi-agent
glpi-agent --force > /dev/null 2>&1

echo "=========================================="
echo "¡COMPLETADO! El equipo ya está en tu GLPI."
echo "=========================================="
