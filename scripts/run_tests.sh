#!/bin/bash

# Script para ejecutar todos los tests y generar informe de cobertura

echo "🧪 Ejecutando tests de la aplicación Flutter..."
flutter test --coverage

if [ $? -eq 0 ]; then
    echo "📊 Generando informe de cobertura con lcov..."
    
    # Verificar si genhtml está disponible
    if command -v genhtml &> /dev/null; then
        genhtml coverage/lcov.info -o coverage/html --no-function-coverage --no-branch-coverage
        echo "✅ Tests completados. Informe disponible en coverage/html/index.html"
    else
        echo "⚠️  genhtml no está instalado. Instala lcov para generar el informe HTML:"
        echo "   macOS: brew install lcov"
        echo "   Linux: sudo apt-get install lcov"
        echo "   El archivo lcov.info está disponible en coverage/lcov.info"
    fi
else
    echo "❌ Algunos tests fallaron. Revisa los errores arriba."
    exit 1
fi
