#!/bin/bash

echo "🚀 Iniciando instalación automatizada (Linux/Mac)..."

# 1. Crear el .env si no existe en la carpeta correcta
if [ ! -f backendPhp/.env ]; then
    echo "📄 Creando archivo .env para el Backend..."
    cp backendPhp/.env.example backendPhp/.env
    # Ajustes automáticos para Docker
    sed -i 's/DB_HOST=127.0.0.1/DB_HOST=db/g' backendPhp/.env
    sed -i 's/DB_PASSWORD=/DB_PASSWORD=root/g' backendPhp/.env
else
    echo "✅ El archivo .env ya existe."
fi

# 2. Levantar Docker
docker-compose up -d --build

# 3. Comandos de Laravel
echo "📦 Configurando Laravel..."
docker-compose exec backend composer install
docker-compose exec backend php artisan key:generate
docker-compose exec backend php artisan migrate:fresh --seed
docker-compose exec backend php artisan l5-swagger:generate

echo "✨ ¡Listo! Accede a:"
echo "Frontend: http://localhost:4200"
echo "Backend: http://localhost:8000/api/documentation"