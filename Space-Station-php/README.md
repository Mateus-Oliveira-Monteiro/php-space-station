# Space Station (PHP + MySQL)

A **plain PHP** project (only **HTML/CSS/PHP**) with pages organized by folder and CRUDs based on the ER diagram.

The system has session-based authentication with access profiles (`admin` and `user`).

## Requirements

- PHP 8+
- MySQL 8+

## How to run (dev)

1. Create the database and tables by running the SQL:

- `database/schema.sql`

2. Set the database credentials:

- `config/config.php`

3. Start PHP's built-in server at the project root:

```bash
cd path/to/Space-Station-php
php -S localhost:8000
```

Open:

- http://localhost:8000

If you use Laravel Valet, just open the local URL configured for the project folder.

## Structure

- `index.php` application home
- `login.php` authentication screen
- `logout.php` ends the session
- `pages/` pages per entity (CRUD)
- `config/` configuration and PDO connection
- `database/` SQL script
- `includes/` layout, utilities and authentication

## How login works

### 1) Users table (`login`)

`database/schema.sql` defines the `login` table with the fields:

- `username` (unique)
- `senha_hash` (password hash, never a plain-text password)
- `perfil` (`admin` or `user`)
- `ativo` (1 active / 0 inactive)

### 2) Authentication flow

Main file: `includes/auth.php`.

- `login.php` receives `username`, `senha` (password) and the "Entrar como administrador" (sign in as administrator) checkbox.
- `auth_login()` looks the user up in the database and checks that:
  - the user exists and is active
  - the password matches, with `password_verify()`
  - if the admin checkbox was ticked, the profile is `admin`
- On success, the user's data is stored in `$_SESSION['auth_user']`.

### 3) Session and session security

The system uses native PHP sessions:

- `auth_start()` calls `session_start()` when needed.
- After login and logout, `session_regenerate_id(true)` runs to reduce the risk of session fixation.
- `auth_user()` centralizes reading the logged-in user.

## Blocking endpoints without login

Access control is centralized in `auth_enforce_current_request()` in `includes/auth.php`.

- No valid session: redirects to `login.php` with a flash message.
- A `user` trying to access `pages/astronauta/*`: blocked and redirected to `/`.

This check is applied globally through:

- `includes/header.php`
- `includes/crud.php`

So even direct access by URL stays protected.

## Profile-based access

- `admin`: full access
- `user`: no access to the `Astronautas` (astronauts) module

Besides the back-end block, the astronaut links are also hidden from regular users in the menu.

## Global logout

- The main menu has a logout button.
- `logout.php` calls `auth_logout()`, clears the authentication session and redirects to `login.php`.

## Password hashing

Passwords are stored as hashes (bcrypt) in `senha_hash`.

- To create a hash: `password_hash($senha, PASSWORD_DEFAULT)`
- To check it at login: `password_verify($senhaDigitada, $hashDoBanco)`

Never store plain-text passwords in the database.

## Access seed (local environment)

If you ran the updated `database/schema.sql`, the initial users are:

- `admin` / `admin123` (`admin` profile)
- `usuario` / `user123` (`user` profile)

> Recommendation: change these passwords right after setting up the environment.
