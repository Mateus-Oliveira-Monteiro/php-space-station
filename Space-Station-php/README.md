# Space Station (PHP + MySQL)

Projeto em **PHP puro** (somente **HTML/CSS/PHP**) com páginas organizadas por pasta e CRUDs baseados no diagrama ER.

## Requisitos

- PHP 8+
- MySQL 8+

## Como rodar (dev)

1. Crie o banco e as tabelas executando o SQL:

- `database/schema.sql`

2. Configure as credenciais do banco:

- `config/config.php`

3. Suba o servidor embutido do PHP apontando para `public/`:

```bash
cd /Users/teteus/Sites/Space-Station-php
php -S localhost:8000 -t public
```

Acesse:

- http://localhost:8000

## Estrutura

- `public/` front (home, assets)
- `pages/` páginas por entidade (CRUD)
- `config/` configuração e conexão PDO
- `database/` script SQL
- `includes/` layout (header/footer) e utilitários
