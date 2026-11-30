# 🚀 Space Station — PHP + MySQL conteinerizado com Docker

Sistema web em **PHP puro** para gerenciar as operações de uma estação espacial: especialidades, astronautas, combustíveis, foguetes, empresas parceiras, relatórios, missões, oxigênio e estações. A infraestrutura inteira sobe com **um comando** via Docker Compose: aplicação, banco e phpMyAdmin.

![PHP](https://img.shields.io/badge/PHP%208.2-777BB4?logo=php&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL%208.0-4479A1?logo=mysql&logoColor=white)
![Docker](https://img.shields.io/badge/Docker%20Compose-2496ED?logo=docker&logoColor=white)
![Apache](https://img.shields.io/badge/Apache-D22128?logo=apache&logoColor=white)

---

## Arquitetura

```mermaid
flowchart LR
    U([Navegador]) -- ":8080" --> APP
    U -- ":8081" --> PMA
    subgraph Docker["Docker Compose · rede app-network"]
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

- O container `app` só sobe depois que o MySQL passa no **healthcheck** (`depends_on: condition: service_healthy`).
- As credenciais vêm de variáveis de ambiente (`.env`). Nenhuma senha fica no código.
- O volume `mysql_data` mantém os dados entre reinicializações.

## Modelo de dados

```mermaid
erDiagram
    ESPECIALIDADE ||--o{ ASTRONAUTA : possui
    COMBUSTIVEL ||--o{ FOGUETE : abastece
    EMPRESA_PARCEIRA ||--o{ MISSAO : patrocina
    ASTRONAUTA ||--o{ MISSAO : tripula
    FOGUETE ||--o{ MISSAO : transporta
    RELATORIO ||--o{ MISSAO : documenta
    MISSAO ||--o{ ESTACAO : abastece
    OXIGENIO ||--o{ ESTACAO : supre
```

O diagrama ER completo, com atributos, está em [`app/modelos/SpaceStationDigramER.png`](app/modelos/SpaceStationDigramER.png), e o diagrama da solução em [`diagrama.png`](diagrama.png).

## Funcionalidades

| Módulo | Operações |
|---|---|
| Especialidades, Combustíveis, Empresas parceiras, Relatórios | CRUD completo |
| Astronautas | CRUD com especialidade (FK) |
| Foguetes | CRUD com tipo de combustível (FK) |
| Missões | CRUD que relaciona astronauta, foguete, empresa e relatório |
| Oxigênio e Estações | Controle de abastecimento da estação por missão |

## Estrutura

```
.
├── app/
│   ├── assets/      # CSS e imagens
│   ├── config/      # config.php e db.php (conexão PDO via variáveis de ambiente)
│   ├── includes/    # cabeçalho, rodapé e funções utilitárias
│   ├── modelos/     # diagramas do banco
│   ├── pages/       # uma pasta de CRUD por entidade
│   └── index.php
├── database/init.sql
├── Dockerfile
├── docker-compose.yml
└── .env.example
```

## Como executar

Pré-requisitos: **Docker** e **Docker Compose**.

```bash
git clone https://github.com/Mateus-Oliveira-Monteiro/php-space-station.git
cd php-space-station
cp .env.example .env          # ajuste as credenciais se quiser
docker compose up --build
```

| Serviço | Endereço |
|---|---|
| Aplicação | http://localhost:8080 |
| phpMyAdmin | http://localhost:8081 (host `db`, usuário e senha do `.env`) |

Para parar: `docker compose down`. Os dados continuam no volume `mysql_data`.

## O que aprendi

- Conteinerização de uma aplicação PHP + MySQL com imagem própria (`Dockerfile`) e orquestração (`docker-compose.yml`).
- Healthcheck e ordem de inicialização entre serviços.
- Inicialização automática do banco com scripts em `docker-entrypoint-initdb.d`.
- Separação de configuração e código com variáveis de ambiente.
- CRUD com PDO e *prepared statements* em PHP puro.

## Equipe

[Mateus Monteiro](https://github.com/Mateus-Oliveira-Monteiro) · [GuiLSDias](https://github.com/GuiLSDias)
