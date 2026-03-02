# Hospital App - Contenerizacion con Docker

Sistema de gestion de pacientes y citas medicas desplegado completamente con contenedores Docker.

## Tecnologias

- **Docker** & **Docker Compose**
- **MySQL 8.0** - Base de datos relacional
- **Node.js 18** + **Express** - Servidor web y API REST
- **React** (via CDN) - Interfaz de usuario

---

## Requisitos

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) instalado y corriendo

---

## Como correr el proyecto

**1. Clonar o descargar el repositorio**

```bash
git clone <url-del-repositorio>
cd docker-citas-medicas
```

**2. Levantar los contenedores**

```bash
docker-compose up --build -d
```

**3. Insertar los 15 registros de prueba**

```bash
Get-Content db/seed.sql | docker exec -i hospital_db mysql -u root -proot1234
```

**4. Abrir en el navegador**

```
http://localhost:3000
```

---

## Comandos utiles

| Comando | Descripcion |
|---|---|
| `docker ps` | Ver contenedores en ejecucion |
| `docker images` | Ver imagenes disponibles |
| `docker-compose down -v` | Bajar contenedores y borrar datos |
| `docker-compose up --build` | Reconstruir y levantar todo |
| `docker logs hospital_web` | Ver logs del servidor web |
| `docker logs hospital_db` | Ver logs de la base de datos |

---

## Estructura del proyecto

```
docker-citas-medicas/
├── docker-compose.yml       # Orquestacion de servicios
├── db/
│   ├── init.sql             # Crea la BD y las tablas
│   └── seed.sql             # Inserta los 15 registros
└── web/
    ├── Dockerfile           # Imagen del servidor Node.js
    ├── package.json         # Dependencias (Express, mysql2)
    ├── app.js               # API REST
    └── public/
        └── index.html       # Frontend React
```

---

## Base de datos

Modelo entidad-relacion con dos tablas relacionadas:

**pacientes** — almacena los datos personales del paciente
| Columna | Tipo |
|---|---|
| id_paciente | INT (PK) |
| nombre | VARCHAR |
| fecha_nacimiento | DATE |
| genero | CHAR |
| telefono | VARCHAR |
| activo | BOOLEAN |
| peso_kg | DECIMAL |

**citas** — almacena las citas medicas de cada paciente
| Columna | Tipo |
|---|---|
| id_cita | INT (PK) |
| id_paciente | INT (FK) |
| fecha_cita | DATE |
| hora_cita | TIME |
| motivo | VARCHAR |
| atendido | BOOLEAN |
| costo | DECIMAL |

---

## Servicios Docker

| Servicio | Contenedor | Puerto |
|---|---|---|
| Base de datos MySQL | hospital_db | 3306 |
| Servidor web Node.js | hospital_web | 3000 |
