#!/bin/sh
set -e

APP_DIR="$PWD/actual_app"

# 1. Instalar herramientas de compilación y SQLite en Alpine
apk add --no-cache git python3 make g++ sqlite-dev

# 2. Si la instalación anterior quedó rota (sin better_sqlite3.node), borrarla
if [ -d "$APP_DIR" ] && [ ! -f "$APP_DIR/node_modules/better-sqlite3/build/Release/better_sqlite3.node" ]; then
    echo "Limpiando instalación anterior incompleta..."
    rm -rf "$APP_DIR"
fi

# 3. Clonar e instalar Actual Server actualizando better-sqlite3 para Node 24
if [ ! -d "$APP_DIR" ]; then
    echo "Clonando Actual Budget..."
    git clone https://github.com/actualbudget/actual-server.git "$APP_DIR"
    cd "$APP_DIR"
    npm install better-sqlite3@latest --save-exact
    npm install
else
    cd "$APP_DIR"
fi

# 4. Arrancar el servidor en el puerto 5006
export ACTUAL_PORT=5006
export ACTUAL_HOSTNAME=0.0.0.0
npm start
