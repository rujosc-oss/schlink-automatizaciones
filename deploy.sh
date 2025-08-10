#!/bin/bash

# Script de despliegue para SCHLINK AUTOMATIZACIONES
# Este script facilita el despliegue del sitio web en Vercel

echo "🚀 Iniciando despliegue de SCHLINK AUTOMATIZACIONES..."
echo "================================================"

# Verificar si Vercel CLI está instalado
if ! command -v vercel &> /dev/null; then
    echo "❌ Vercel CLI no está instalado."
    echo "📥 Instalando Vercel CLI..."
    npm install -g vercel
fi

# Verificar si estamos en el directorio correcto
if [ ! -f "package.json" ]; then
    echo "❌ No se encontró package.json. Por favor, ejecuta este script desde el directorio raíz del proyecto."
    exit 1
fi

# Ejecutar linting
echo "🔍 Verificando calidad del código..."
npm run lint
if [ $? -ne 0 ]; then
    echo "❌ El código no pasó la verificación de calidad. Por favor, corrige los errores antes de desplegar."
    exit 1
fi

echo "✅ Código verificado correctamente"

# Preguntar por el tipo de despliegue
echo ""
echo "📋 ¿Cómo quieres desplegar el sitio?"
echo "1) Despliegue de producción (recomendado)"
echo "2) Despliegue de vista previa"
echo "3) Salir"
read -p "Selecciona una opción [1-3]: " choice

case $choice in
    1)
        echo "🚀 Desplegando en producción..."
        vercel --prod
        ;;
    2)
        echo "👀 Desplegando vista previa..."
        vercel
        ;;
    3)
        echo "👋 Saliendo..."
        exit 0
        ;;
    *)
        echo "❌ Opción no válida"
        exit 1
        ;;
esac

if [ $? -eq 0 ]; then
    echo ""
    echo "🎉 ¡Despliegue completado con éxito!"
    echo "📱 Tu sitio web de SCHLINK AUTOMATIZACIONES está ahora en línea."
    echo "🔗 URL del sitio: https://schlink-automatizaciones.vercel.app"
    echo ""
    echo "📝 No olvides:"
    echo "   - Configurar tu dominio personalizado en Vercel"
    echo "   - Verificar que toda la información de contacto es correcta"
    echo "   - Probar el sitio en diferentes dispositivos"
else
    echo "❌ Hubo un error durante el despliegue. Por favor, revisa los mensajes de error."
fi