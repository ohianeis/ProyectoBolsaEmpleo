@echo off
title Instalador Bolsa de Empleo - Docker
echo 🚀 Iniciando instalacion automatizada para Windows...

:: 1. Crear el .env en la carpeta CORRECTA (backendPhp)
if not exist "backendPhp\.env" (
    echo 📄 Creando archivo .env para Laravel...
    (
      echo APP_NAME=BolsaEmpleoCIP
      echo APP_ENV=local
      echo APP_KEY=
      echo APP_DEBUG=true
      echo APP_URL=http://localhost:8000
      echo.
      echo DB_CONNECTION=mysql
      echo DB_HOST=db
      echo DB_PORT=3306
      echo DB_DATABASE=bolsa_empleo
      echo DB_USERNAME=root
      echo DB_PASSWORD=root
      echo.
      echo SESSION_DOMAIN=localhost
      echo SANCTUM_STATEFUL_DOMAINS=localhost:4200
      echo.
      echo # Variables para el Admin inicial
      echo ADMIN_NAME="Administraor CIP Burlada"
      echo ADMIN_EMAIL=admin@example.com
      echo ADMIN_PASSWORD=administrador
    ) > backendPhp\.env
    echo ✅ Archivo .env configurado en backendPhp.
) else (
    echo ✅ El archivo .env ya existe en backendPhp.
)

:: 2. Levantar Docker
echo 🛠️ Levantando contenedores (esto puede tardar la primera vez)...
docker-compose up -d --build

:: 3. Esperar a MySQL (Aumentamos a 20s para estar seguros)
echo ⏳ Esperando a que la base de datos este lista...
timeout /t 20 /nobreak > nul

:: 4. Comandos de Laravel (Usando el nombre del servicio 'backend')
echo 📦 Instalando dependencias de PHP...
docker-compose exec backend composer install

echo 🔑 Generando claves y migrando base de datos...
docker-compose exec backend php artisan key:generate
docker-compose exec backend php artisan migrate:fresh --seed

echo 📝 Generando documentacion Swagger...
docker-compose exec backend php artisan l5-swagger:generate

echo 🧹 Limpiando cache...
docker-compose exec backend php artisan config:clear
docker-compose exec backend php artisan route:clear

echo.
echo ✨ ¡TODO LISTO! ✨
echo --------------------------------------------------
echo Frontend:      http://localhost:4200
echo PhpMyAdmin:    http://localhost:8081
echo Backend/API:   http://localhost:8000
echo Swagger:       http://localhost:8000/api/documentation
echo --------------------------------------------------
echo Pulsa cualquier tecla para salir...
pause > nul