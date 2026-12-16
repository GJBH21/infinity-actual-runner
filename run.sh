#!/bin/sh
set -e

APP_DIR="$PWD/actual_app"

# 1. Instalar herramientas y compiladores desde Alpine Linux
apk add --no-cache git python3 make g++ sqlite-dev

# 2. Clonar e instalar Actual Server
if [ ! -d "$APP_DIR" ]; then
    echo "Clonando Actual Budget..."
    git clone https://github.com/actualbudget/actual-server.git "$APP_DIR"
    cd "$APP_DIR"
    # Instalar usando la librería SQLite del sistema
    npm_config_sqlite=/usr npm install
else
    cd "$APP_DIR"
fi

# 3. Arrancar el servidor en el puerto 5006
export ACTUAL_PORT=5006
export ACTUAL_HOSTNAME=0.0.0.0
npm start
