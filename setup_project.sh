#!/bin/bash

# =================================================================
# Script de preparación de entorno para el Proyecto
# Propósito: Actualizar sistema e instalar herramientas básicas
# =================================================================

# Colores para mejorar la legibilidad de los mensajes
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # Sin color

echo -e "${BLUE}=== Iniciando preparación del entorno ===${NC}"

# 1. Actualizar paquetes
echo -e "\n${GREEN}[1/5] Actualizando lista de paquetes del sistema...${NC}"
sudo apt update && sudo apt upgrade -y

# 2. Instalar Git
echo -e "\n${GREEN}[2/5] Instalando Git...${NC}"
sudo apt install git -y

# 3. Instalar Python3
echo -e "\n${GREEN}[3/5] Instalando Python3 y herramientas esenciales...${NC}"
sudo apt install python3 python3-pip -y

# 4. Instalar Docker
echo -e "\n${GREEN}[4/5] Instalando Docker...${NC}"
# Nota: Instalación simplificada para el simulacro
sudo apt install docker.io -y
sudo systemctl start docker
sudo systemctl enable docker

# 5. Crear carpetas del proyecto
echo -e "\n${GREEN}[5/5] Configurando estructura de directorios del proyecto...${NC}"
PROJECT_NAME="mi_proyecto_linux"
mkdir -p $PROJECT_NAME/{src,docs,data,scripts,config}

echo -e "\n${BLUE}=== Proceso finalizado correctamente ===${NC}"
echo -e "Estructura creada en: $(pwd)/$PROJECT_NAME"
ls -R $PROJECT_NAME