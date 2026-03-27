# 💼 Proyecto Bolsa de Empleo (Fullstack)

Este proyecto es una plataforma de gestión de empleo que utiliza **Angular** para el Frontend y **Laravel** para el Backend API, todo orquestado con **Docker** para un despliegue inmediato.

---

## 📋 Requisitos Previos
* Tener instalado [Docker Desktop](https://www.docker.com/products/docker-desktop/).
* Asegurarse de que Docker Desktop esté en ejecución.
* **Importante:** Cerrar WAMP, XAMPP o cualquier servicio que use los puertos 80, 8000 o 3306.

---

## 🚀 Instalación Rápida

### En Windows 🪟
Simplemente ejecuta el archivo automatizado situado en la raíz:
👉 **`instalar.bat`**

### En Linux / Mac 🐧🍎
Ejecuta el script de shell:
```bash
chmod +x instalar.sh
./instalar.sh

⚠️ Solución de Problemas (Troubleshooting)
Error de puerto 3306 (MySQL)
Si al ejecutar el script ves un error que dice Port 3306 is already in use, es porque tienes otro MySQL corriendo (WAMP/XAMPP).

Para solucionarlo:

Abre el Administrador de Tareas (Ctrl + Shift + Esc).

Ve a la pestaña Detalles.

Busca mysqld.exe, haz clic derecho y selecciona Finalizar tarea.

Vuelve a ejecutar el instalar.bat.

Error de puertos 8000 o 4200
Si estos puertos están ocupados, asegúrate de haber cerrado cualquier terminal donde hayas ejecutado previamente php artisan serve o ng serve.


🔗 Accesos Directos
Una vez finalizado el script, puedes acceder a:

Frontend: http://localhost:4200
administrador: admin@admin.com pass:administrador

Backend API: http://localhost:8000

Documentación Swagger: http://localhost:8000/api/documentation

phpMyAdmin: http://localhost:8081 (Usuario: root / Pass: root)