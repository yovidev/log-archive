#!/bin/bash

# Verifica si se proporcionó un argumento
if [ -z "$1" ]; then
  echo "Uso: log-archive <directorio-de-logs>"
  exit 1
fi

LOG_DIR="$1"

# Verifica si el directorio existe
if [ ! -d "$LOG_DIR" ]; then
  echo "Error: El directorio '$LOG_DIR' no existe."
  exit 1
fi

# Crea carpeta de archivos si no existe
ARCHIVE_DIR="./archives"
mkdir -p "$ARCHIVE_DIR"

# Genera nombre de archivo con fecha y hora
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
ARCHIVE_NAME="logs_archive_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${ARCHIVE_DIR}/${ARCHIVE_NAME}"

# Comprime el contenido del directorio
tar -czf "$ARCHIVE_PATH" -C "$LOG_DIR" .

# Registra la operación en archive.log
echo "${TIMESTAMP} - Archivo creado: ${ARCHIVE_NAME}" >> archive.log

# Mensaje final
echo "Archivo creado: $ARCHIVE_PATH"