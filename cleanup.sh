#!/bin/bash

# Script para limpiar archivos temporales
# Uso: ./cleanup.sh /ruta/a/limpiar [edad_en_días]

FOLDER="${1:-.}"           # Carpeta (default: actual)
DAYS="${2:-7}"             # Antigüedad en días (default: 7)

echo "🧹 Limpiando archivos temporales..."
echo "📁 Carpeta: $FOLDER"
echo "📅 Archivos más viejos de $DAYS días"
echo ""

# Buscar y mostrar archivos a borrar
echo "📋 Archivos encontrados:"
find "$FOLDER" -type f \( -name "*.tmp" -o -name "*.log" -o -name "*.cache" \) -mtime +$DAYS

echo ""
read -p "¿Continuar con borrado? (s/n) " -n 1 -r
echo

if [[ $REPLY =~ ^[Ss]$ ]]; then
    find "$FOLDER" -type f \( -name "*.tmp" -o -name "*.log" -o -name "*.cache" \) -mtime +$DAYS -delete
    echo "✅ Limpieza completada"
else
    echo "❌ Cancelado"
fi
