# Usamos una imagen de Node.js (ajusta la versión si tu proyecto es antiguo, 18 o 20 suelen ser las estándar hoy)
FROM node:20

# Directorio de trabajo dentro del contenedor
WORKDIR /app

# Instalamos el Angular CLI de forma global
RUN npm install -g @angular/cli

# Copiamos el package.json y el package-lock.json primero para aprovechar la caché de Docker
COPY package*.json ./

# Instalamos las dependencias
RUN npm install

# Copiamos el resto del código
COPY . .

# Exponemos el puerto por defecto de Angular
EXPOSE 4200

# Comando para arrancar el servidor de desarrollo
# El flag --host 0.0.0.0 es CRUCIAL para que Docker deje pasar la conexión
CMD ["ng", "serve", "--host", "0.0.0.0"]