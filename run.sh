#!/bin/sh
set -e

APP_DIR="$PWD/actual_app"
NODE_DIR="$PWD/node20"

# 1. Descargar Node.js v20 LTS oficial para Linux ARM64 (musl/Alpine)
if [ ! -d "$NODE_DIR" ]; then
    echo "Descargando Node.js v20 para ARM64..."
    apk add --no-cache curl tar python3 make g++ sqlite-dev
    curl -fsSL https://unofficial-builds.nodejs.org/download/release/v20.18.1/node-v20.18.1-linux-arm64-musl.tar.xz -o node20.tar.xz
    mkdir -p "$NODE_DIR"
    tar -xJf node20.tar.xz -C "$NODE_DIR" --strip-components=1
    rm node20.tar.xz
fi

export PATH="$NODE_DIR/bin:$PATH"

# 2. Clonar e instalar Actual Server usando Node 20
if [ ! -d "$APP_DIR" ]; then
    echo "Clonando Actual Budget..."
    git clone https://github.com/actualbudget/actual-server.git "$APP_DIR"
    cd "$APP_DIR"
    npm install
else
    cd "$APP_DIR"
fi

# 3. Arrancar el servidor en el puerto 5006
export ACTUAL_PORT=5006
export ACTUAL_HOSTNAME=0.0.0.0
npm start
