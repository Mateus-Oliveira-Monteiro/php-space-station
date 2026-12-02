# 🚀 Space Station — PHP + MySQL containerized with Docker

A **plain PHP** web system to manage the operations of a space station: specialties, astronauts, fuels, rockets, partner companies, reports, missions, oxygen and stations. The whole infrastructure starts with **one command** via Docker Compose: application, database and phpMyAdmin.

![PHP](https://img.shields.io/badge/PHP%208.2-777BB4?logo=php&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL%208.0-4479A1?logo=mysql&logoColor=white)
![Docker](https://img.shields.io/badge/Docker%20Compose-2496ED?logo=docker&logoColor=white)
![Apache](https://img.shields.io/badge/Apache-D22128?logo=apache&logoColor=white)

---

## Architecture

```mermaid
flowchart LR
    U([Browser]) -- ":8080" --> APP
    U -- ":8081" --> PMA
    subgraph Docker["Docker Compose · app-network"]
        APP["app<br/>PHP 8.2 + Apache<br/>PDO MySQL"]
        PMA["phpmyadmin"]
        DB[("db<br/>MySQL 8.0")]
        V[["volume<br/>mysql_data"]]
    end
    APP -- "PDO · DB_HOST=db" --> DB
    PMA --> DB
    DB --- V
    I["database/init.sql<br/>DDL + seed"] -. "docker-entrypoint-initdb.d" .-> DB
```

- The `app` container only starts after MySQL passes its **healthcheck** (`depends_on: condition: service_healthy`).
- Credentials come from environment variables (`.env`). No password lives in the code.
- The `mysql_data` volume keeps the data between restarts.

## Data model

```mermaid
erDiagram
    ESPECIALIDADE ||--o{ ASTRONAUTA : has
    COMBUSTIVEL ||--o{ FOGUETE : fuels
    EMPRESA_PARCEIRA ||--o{ MISSAO : sponsors
    ASTRONAUTA ||--o{ MISSAO : crews
    FOGUETE ||--o{ MISSAO : carries
    RELATORIO ||--o{ MISSAO : documents
    MISSAO ||--o{ ESTACAO : supplies
    OXIGENIO ||--o{ ESTACAO : supplies
```

*(Entities: especialidade = specialty, combustível = fuel, foguete = rocket, empresa parceira = partner company, missão = mission, relatório = report, oxigênio = oxygen, estação = station.)*

The full ER diagram, with attributes, is in [`app/modelos/SpaceStationDigramER.png`](app/modelos/SpaceStationDigramER.png), and the solution diagram is in [`diagrama.png`](diagrama.png).

## Features

| Module | Operations |
|---|---|
| Specialties, Fuels, Partner companies, Reports | Full CRUD |
| Astronauts | CRUD with specialty (FK) |
| Rockets | CRUD with fuel type (FK) |
| Missions | CRUD linking astronaut, rocket, company and report |
| Oxygen and Stations | Station supply control per mission |

## Structure

```
.
├── app/
│   ├── assets/      # CSS and images
│   ├── config/      # config.php and db.php (PDO connection via environment variables)
│   ├── includes/    # header, footer and helper functions
│   ├── modelos/     # database diagrams
│   ├── pages/       # one CRUD folder per entity
│   └── index.php
├── database/init.sql
├── Dockerfile
├── docker-compose.yml
└── .env.example
```

## How to run

Prerequisites: **Docker** and **Docker Compose**.

```bash
git clone https://github.com/Mateus-Oliveira-Monteiro/php-space-station.git
cd php-space-station
cp .env.example .env          # adjust the credentials if you want
docker compose up --build
```

| Service | Address |
|---|---|
| Application | http://localhost:8080 |
| phpMyAdmin | http://localhost:8081 (host `db`, user and password from `.env`) |

To stop: `docker compose down`. The data stays in the `mysql_data` volume.

## What I learned

- Containerizing a PHP + MySQL application with a custom image (`Dockerfile`) and orchestration (`docker-compose.yml`).
- Healthchecks and startup order between services.
- Automatic database initialization with scripts in `docker-entrypoint-initdb.d`.
- Separating configuration from code with environment variables.
- CRUD with PDO and *prepared statements* in plain PHP.

## Team

[Mateus Monteiro](https://github.com/Mateus-Oliveira-Monteiro) · [GuiLSDias](https://github.com/GuiLSDias)
