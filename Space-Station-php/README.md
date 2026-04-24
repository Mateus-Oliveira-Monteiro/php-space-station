# Space Station (PHP + MySQL)

Projeto em **PHP puro** (somente **HTML/CSS/PHP**) com páginas organizadas por pasta e CRUDs baseados no diagrama ER.

O sistema possui autenticação por sessão com perfis de acesso (`admin` e `user`).

## Requisitos

- PHP 8+
- MySQL 8+

## Como rodar (dev)

1. Crie o banco e as tabelas executando o SQL:

- `database/schema.sql`

2. Configure as credenciais do banco:

- `config/config.php`

3. Suba o servidor embutido do PHP na raiz do projeto:

```bash
cd /Users/teteus/Sites/Space-Station-php
php -S localhost:8000
```

Acesse:

- http://localhost:8000

Se você usa Laravel Valet, basta abrir a URL local configurada para a pasta do projeto.

## Estrutura

- `index.php` home da aplicação
- `login.php` tela de autenticação
- `logout.php` encerramento de sessão
- `pages/` páginas por entidade (CRUD)
- `config/` configuração e conexão PDO
- `database/` script SQL
- `includes/` layout, utilitários e autenticação

## Como o login funciona

### 1) Tabela de usuários (`login`)

O `database/schema.sql` define a tabela `login` com campos:

- `username` (único)
- `senha_hash` (hash da senha, nunca senha em texto puro)
- `perfil` (`admin` ou `user`)
- `ativo` (1 ativo / 0 inativo)

### 2) Fluxo de autenticação

Arquivo principal: `includes/auth.php`.

- A tela `login.php` recebe `username`, `senha` e o checkbox `Entrar como administrador`.
- A função `auth_login()` busca o usuário no banco e valida:
  - usuário existe e está ativo
  - senha com `password_verify()`
  - se o checkbox admin foi marcado, o perfil precisa ser `admin`
- Em sucesso, os dados do usuário são salvos em `$_SESSION['auth_user']`.

### 3) Sessão e segurança de sessão

O sistema usa sessão PHP nativa:

- `auth_start()` garante `session_start()` quando necessário.
- Após login e logout, é executado `session_regenerate_id(true)` para reduzir risco de session fixation.
- `auth_user()` centraliza leitura do usuário logado.

## Barramento de endpoint sem login

O bloqueio de acesso é centralizado por `auth_enforce_current_request()` em `includes/auth.php`.

- Sem sessão válida: redireciona para `login.php` com mensagem flash.
- Usuário `user` tentando acessar `pages/astronauta/*`: bloqueia e redireciona para `/`.

Esse barramento é aplicado globalmente por:

- `includes/header.php`
- `includes/crud.php`

Com isso, mesmo acesso direto por URL continua protegido.

## Controle por perfil

- `admin`: acesso completo
- `user`: sem acesso ao módulo `Astronautas`

Além do bloqueio no backend, os links de astronautas também são ocultados para usuário comum no menu.

## Logout global

- Existe botão de logout no menu principal.
- `logout.php` chama `auth_logout()`, limpa a sessão de autenticação e redireciona para `login.php`.

## Criptografia de senhas

As senhas são armazenadas com hash (bcrypt) em `senha_hash`.

- Para criar hash: `password_hash($senha, PASSWORD_DEFAULT)`
- Para validar hash no login: `password_verify($senhaDigitada, $hashDoBanco)`

Nunca salve senha em texto puro no banco.

## Seed de acesso (ambiente local)

Se você executou o `database/schema.sql` atualizado, os usuários iniciais são:

- `admin` / `admin123` (perfil `admin`)
- `usuario` / `user123` (perfil `user`)

> Recomendação: troque essas senhas imediatamente após subir o ambiente.
