#!/bin/bash

# Script para ejecutar tests del paquete bin/

echo "🧪 Ejecutando tests del paquete bin/..."
dart test test/bin/ --reporter expanded

echo "✅ Tests del paquete bin/ completados"
