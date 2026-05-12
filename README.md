# GestInmo

Sistema de gestión de archivos en procesos de compra y venta inmobiliaria.

## Arquitectura

| Servicio   | Tecnología              | Puerto |
|------------|-------------------------|--------|
| Frontend   | Vue 3 + Nginx           | 3000   |
| Backend    | Spring Boot 3 + Java 17 | —      |
| Base datos | PostgreSQL 15           | —      |

El frontend se sirve desde Nginx, que actúa como proxy: las peticiones a `/api/*` se redirigen al backend internamente. Solo el puerto `3000` queda expuesto al host.

## Requisitos

- [Docker](https://docs.docker.com/get-docker/) 24+
- [Docker Compose](https://docs.docker.com/compose/) v2+

## Despliegue

### 1. Clonar el repositorio

```bash
git clone <url-del-repositorio>
cd GestInmo
```

### 2. Configurar las variables de entorno

```bash
cp .env.example .env
```

Editar `.env` con los valores reales:

```env
DB_USER=gestinmo_user
DB_PASSWORD=contraseña_segura
JWT_SECRET=secreto_largo_de_al_menos_32_caracteres
GOOGLE_CREDENTIALS=
```

### 3. Levantar la aplicación

```bash
docker-compose up --build
```

La primera vez descarga las imágenes base y compila ambos proyectos. Las siguientes ejecuciones son más rápidas.

Una vez iniciado, la aplicación estará disponible en:

```
http://localhost:3000
```

### 4. Detener la aplicación

```bash
# Detener sin borrar datos
docker-compose down

# Detener y borrar la base de datos
docker-compose down -v
```

## Registro de asesores

El registro de nuevos asesores requiere una **contraseña maestra** almacenada en la base de datos (tabla `administrators`). Esta se configura en la migración `V14` de Flyway y se verifica en el endpoint:

```
POST /api/public/auth/register
```

```json
{
  "name": "Nombre Asesor",
  "login": "correo@ejemplo.com",
  "password": "contraseña_asesor",
  "masterPassword": "clave_maestra"
}
```

> Si se cambia el hash en `V14` y la base de datos ya existe, es necesario eliminar el volumen y volver a iniciar para que Flyway aplique la migración desde cero:
> ```bash
> docker-compose down -v && docker-compose up --build
> ```

## Documentación de la API

Con la aplicación corriendo, la documentación Swagger está disponible en:

```
http://localhost:3000/api/public/swagger-ui
```
