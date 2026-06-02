# Space Station – Conteinerização de Aplicação PHP + MySQL

## Descrição do Projeto
O **Space Station** é um sistema web desenvolvido em PHP puro para gerenciar operações em uma estação espacial. A aplicação possui um conjunto completo de telas de cadastro (CRUD) para gerenciar Especialidades, Astronautas, Combustíveis, Foguetes, Empresas Parceiras, Relatórios, Missões, abastecimento de Oxigênio e dados das Estações. 

A infraestrutura do projeto foi totalmente conteinerizada usando **Docker** e **Docker Compose**, tornando o ambiente de desenvolvimento e produção altamente reprodutível e isolado.

---

## Tecnologias Utilizadas
* **PHP 8.2** (com Apache HTTP Server)
* **MySQL 8.0** (Banco de Dados Relacional)
* **phpMyAdmin** (Gerenciamento do Banco via Web)
* **Docker** & **Docker Compose** (Conteinerização e Orquestração)

---

## Estrutura do Projeto
O projeto está organizado da seguinte forma:

```text
projeto/
│
├── app/                      # Arquivos da aplicação PHP
│   ├── assets/               # Folhas de estilo (CSS) e imagens
│   ├── config/               # Arquivos de configuração de banco de dados e conexão PDO
│   ├── includes/             # Cabeçalhos, rodapés e funções utilitárias (DRY)
│   ├── modelos/              # Lógica de negócio e regras adicionais
│   ├── pages/                # Telas de CRUD para cada entidade do sistema
│   └── index.php             # Página principal da aplicação
│
├── database/                 # Scripts de banco de dados
│   └── init.sql              # Script DDL (tabelas) e DML (registros iniciais/seed)
│
├── Dockerfile                # Configuração da imagem Docker para o container PHP
├── docker-compose.yml        # Orquestração dos containers (app, db, phpmyadmin)
├── .env                      # Variáveis de ambiente com as credenciais do banco
├── README.md                 # Documentação do projeto (este arquivo)
└── diagrama.png              # Diagrama da arquitetura da solução
```

---

## Diagrama da Solução
Abaixo está o diagrama arquitetural que representa o fluxo de requisição da aplicação e a infraestrutura conteinerizada:

![Diagrama da Solução](diagrama.png)

---

## Como Executar

### Pré-requisitos
Certifique-se de ter instalado em sua máquina:
* [Docker](https://www.docker.com/)
* [Docker Compose](https://docs.docker.com/compose/)

### Passo a Passo

1. **Clonar o Repositório**
   ```bash
   git clone <URL_DO_SEU_REPOSITORIO>
   cd php-space-station
   ```

2. **Inicializar os Containers**
   Execute o seguinte comando para construir a imagem PHP e subir toda a infraestrutura:
   ```bash
   docker-compose up --build
   ```

3. **Acessar os Serviços**
   * **Aplicação PHP**: Acesse no navegador pelo endereço [http://localhost:8080](http://localhost:8080)
   * **phpMyAdmin**: Acesse no navegador pelo endereço [http://localhost:8081](http://localhost:8081)
     * *Servidor (Host):* `db`
     * *Usuário:* `usuario` (ou `root`)
     * *Senha:* `senha123` (ou `root`)

4. **Desligar a Infraestrutura**
   Para parar e remover os containers, execute:
   ```bash
   docker-compose down
   ```
   *Nota: Os dados inseridos no banco permanecerão salvos graças ao volume persistente `mysql_data`.*

---

## Evidências de Funcionamento

> [!NOTE]
> Insira abaixo as capturas de tela solicitadas para comprovação do funcionamento.

### 1. Containers em Execução
*(Insira aqui o print do terminal rodando `docker ps` ou o painel do Docker Desktop demonstrando os containers `app`, `db` e `phpmyadmin` ativos)*

### 2. Aplicação Funcionando
*(Insira aqui o print do navegador em `http://localhost:8080` exibindo a página principal ou alguma tela de CRUD)*

### 3. Banco de Dados Populado
*(Insira aqui o print do phpMyAdmin em `http://localhost:8081` ou do banco de dados mostrando as tabelas com os registros iniciais carregados via `init.sql`)*
