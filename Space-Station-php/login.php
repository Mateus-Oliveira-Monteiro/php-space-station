<?php
declare(strict_types=1);

require_once __DIR__ . '/includes/auth.php';

if (auth_is_logged_in()) {
    redirect('/');
}

$username = '';
$asAdmin = false;
$errors = [];
$flash = flash_get();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $username = trim((string)($_POST['username'] ?? ''));
    $password = (string)($_POST['senha'] ?? '');
    $asAdmin = isset($_POST['login_admin']);

    if ($username === '') {
        $errors[] = 'Usuário é obrigatório.';
    }
    if ($password === '') {
        $errors[] = 'Senha é obrigatória.';
    }

    if (!$errors) {
        if (auth_login($username, $password, $asAdmin)) {
            flash_set('ok', 'Login realizado com sucesso.');
            redirect('/');
        }

        $errors[] = $asAdmin
            ? 'Credenciais inválidas ou perfil sem permissão de administrador.'
            : 'Credenciais inválidas.';
    }
}
?><!doctype html>
<html lang="pt-br">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Login - Space Station</title>
  <link rel="stylesheet" href="/assets/style.css" />
</head>
<body>
<div class="container" style="max-width:460px;padding-top:48px;">
  <div class="card">
    <h2>Entrar no sistema</h2>

    <?php if ($flash): ?>
      <div class="flash <?= $flash['type'] === 'ok' ? 'ok' : 'err' ?>">
        <?= h($flash['message']) ?>
      </div>
    <?php endif; ?>

    <?php if ($errors): ?>
      <div class="flash err"><?php foreach ($errors as $error): ?><div><?= h($error) ?></div><?php endforeach; ?></div>
    <?php endif; ?>

    <form method="post">
      <label for="username">Usuário</label>
      <input id="username" class="input" name="username" value="<?= h($username) ?>" maxlength="45" required />

      <label for="senha">Senha</label>
      <input id="senha" class="input" type="password" name="senha" required />

      <label style="display:flex;align-items:center;gap:8px;margin-top:12px;">
        <input type="checkbox" name="login_admin" <?= $asAdmin ? 'checked' : '' ?> />
        Entrar como administrador
      </label>

      <br />
      <button class="btn primary" type="submit">Entrar</button>
    </form>

    <p class="small">Acesso por perfil: admin tem acesso total; usuário comum não acessa Astronautas.</p>
  </div>
</div>
</body>
</html>


