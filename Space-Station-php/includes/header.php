<?php
declare(strict_types=1);
require_once __DIR__ . '/util.php';
if (session_status() !== PHP_SESSION_ACTIVE) {
    session_start();
}
$flash = flash_get();
?><!doctype html>
<html lang="pt-br">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title><?= h($title ?? 'Space Station') ?></title>
  <link rel="stylesheet" href="/assets/style.css" />
</head>
<body>
<nav>
  <span class="brand">Space Station</span>
  <a href="/">Home</a>
  <a href="/pages/especialidade/index.php">Especialidades</a>
  <a href="/pages/astronauta/index.php">Astronautas</a>
  <a href="/pages/combustivel/index.php">Combustíveis</a>
  <a href="/pages/foguete/index.php">Foguetes</a>
  <a href="/pages/empresa_parceira/index.php">Empresas</a>
  <a href="/pages/relatorio/index.php">Relatórios</a>
  <a href="/pages/missao/index.php">Missões</a>
  <a href="/pages/oxigenio/index.php">Oxigênio</a>
  <a href="/pages/estacao/index.php">Estações</a>
</nav>
<div class="container">
<?php if ($flash): ?>
  <div class="flash <?= $flash['type'] === 'ok' ? 'ok' : 'err' ?>">
    <?= h($flash['message']) ?>
  </div>
<?php endif; ?>

