# WordPress + WooCommerce Docker Project

Este proyecto levanta un entorno de WordPress con WooCommerce autoinstalado usando Docker.

## Instrucciones para levantar el entorno

1. **Asegúrate de tener Docker instalado y ejecutándose.**
2. **Ejecuta el siguiente comando en la raíz del proyecto:**
   ```powershell
   docker compose up -d
   ```
3. **Espera un momento.** El contenedor `wpcli` se encargará de:
   - Esperar a que la base de datos esté lista.
   - Instalar el núcleo de WordPress.
   - Instalar y activar el plugin de **WooCommerce**.
4. **Accede al sitio:**
   - URL: [http://localhost:8000](http://localhost:8000)
   - Admin User: `admin`
   - Admin Password: `admin123`

## Estructura del Proyecto

- `wordpress/` (raíz): Contiene el core de WordPress descargado.
- `docker-compose.yml`: Configuración de servicios (db, wordpress, wpcli).
- `.env`: Variables de entorno para la base de datos.
- `wp-cli.sh`: Script de automatización de instalación.

## Comandos Útiles

- `docker compose stop`: Detiene los contenedores.
- `docker compose down -v`: Elimina los contenedores y los datos de la DB (volumen).
- `docker compose logs -f wpcli`: Ver el progreso de la instalación automática.
