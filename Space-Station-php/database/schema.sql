-- database/schema.sql
-- MySQL 8+

CREATE DATABASE IF NOT EXISTS space_station
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE space_station;

-- =========
-- Tabelas base
-- =========

CREATE TABLE IF NOT EXISTS especialidade (
  idEspecialidade INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(45) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS combustivel (
  idCombustivel INT AUTO_INCREMENT PRIMARY KEY,
  tipo VARCHAR(45) NOT NULL,
  marca VARCHAR(45) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS relatorio (
  idRelatorio INT AUTO_INCREMENT PRIMARY KEY,
  descricao TEXT NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS empresa_parceira (
  idEmpresaParceira INT AUTO_INCREMENT PRIMARY KEY,
  nomeEmpresa VARCHAR(45) NOT NULL,
  pais VARCHAR(45) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS foguete (
  idFoguete INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(45) NOT NULL,
  combustivel_idCombustivel INT NOT NULL,
  localLancamento VARCHAR(45) NOT NULL,
  CONSTRAINT fk_foguete_combustivel
    FOREIGN KEY (combustivel_idCombustivel) REFERENCES combustivel(idCombustivel)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS astronauta (
  idAstronauta INT AUTO_INCREMENT PRIMARY KEY,
  nomeAstro VARCHAR(45) NOT NULL,
  pais VARCHAR(45) NOT NULL,
  especialidade_idEspecialidade INT NOT NULL,
  CONSTRAINT fk_astronauta_especialidade
    FOREIGN KEY (especialidade_idEspecialidade) REFERENCES especialidade(idEspecialidade)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS missao (
  idMissao INT AUTO_INCREMENT PRIMARY KEY,
  nomeMissao VARCHAR(45) NOT NULL,
  duracaoDias INT NOT NULL,
  motivo TEXT NOT NULL,

  empresaParceira_idEmpresaParceira INT NOT NULL,
  astronauta_idAstronauta INT NOT NULL,
  foguete_idFoguete INT NOT NULL,
  foguete_combustivel_idCombustivel INT NOT NULL,
  relatorio_idRelatorio INT NOT NULL,

  CONSTRAINT fk_missao_empresa
    FOREIGN KEY (empresaParceira_idEmpresaParceira) REFERENCES empresa_parceira(idEmpresaParceira)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,

  CONSTRAINT fk_missao_astronauta
    FOREIGN KEY (astronauta_idAstronauta) REFERENCES astronauta(idAstronauta)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,

  CONSTRAINT fk_missao_foguete
    FOREIGN KEY (foguete_idFoguete) REFERENCES foguete(idFoguete)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,

  CONSTRAINT fk_missao_foguete_comb
    FOREIGN KEY (foguete_combustivel_idCombustivel) REFERENCES combustivel(idCombustivel)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,

  CONSTRAINT fk_missao_relatorio
    FOREIGN KEY (relatorio_idRelatorio) REFERENCES relatorio(idRelatorio)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS oxigenio (
  idOxigenio INT AUTO_INCREMENT PRIMARY KEY,
  quantidadeAbastecida FLOAT NOT NULL,
  estado VARCHAR(45) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS estacao (
  idEstacao INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(45) NOT NULL,
  quantidadeModulos VARCHAR(45) NOT NULL,
  estaAtiva TINYINT(1) NOT NULL DEFAULT 1,

  missao_idMissao INT NOT NULL,
  missao_empresaParceira_idEmpresaParceira INT NOT NULL,
  missao_astronauta_idAstronauta INT NOT NULL,
  missao_foguete_idFoguete INT NOT NULL,
  missao_foguete_combustivel_idCombustivel INT NOT NULL,

  temperatura FLOAT NOT NULL,
  oxigenio_idOxigenio INT NOT NULL,

  CONSTRAINT fk_estacao_missao
    FOREIGN KEY (missao_idMissao) REFERENCES missao(idMissao)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,

  CONSTRAINT fk_estacao_empresa
    FOREIGN KEY (missao_empresaParceira_idEmpresaParceira) REFERENCES empresa_parceira(idEmpresaParceira)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,

  CONSTRAINT fk_estacao_astronauta
    FOREIGN KEY (missao_astronauta_idAstronauta) REFERENCES astronauta(idAstronauta)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,

  CONSTRAINT fk_estacao_foguete
    FOREIGN KEY (missao_foguete_idFoguete) REFERENCES foguete(idFoguete)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,

  CONSTRAINT fk_estacao_foguete_comb
    FOREIGN KEY (missao_foguete_combustivel_idCombustivel) REFERENCES combustivel(idCombustivel)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,

  CONSTRAINT fk_estacao_oxigenio
    FOREIGN KEY (oxigenio_idOxigenio) REFERENCES oxigenio(idOxigenio)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Tabela de login (sem telas por enquanto)
CREATE TABLE IF NOT EXISTS login (
  idLogin INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(45) NOT NULL,
  senha VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

-- Índices úteis
CREATE INDEX idx_astronauta_especialidade ON astronauta(especialidade_idEspecialidade);
CREATE INDEX idx_foguete_combustivel ON foguete(combustivel_idCombustivel);
CREATE INDEX idx_missao_empresa ON missao(empresaParceira_idEmpresaParceira);
CREATE INDEX idx_missao_astronauta ON missao(astronauta_idAstronauta);
CREATE INDEX idx_missao_foguete ON missao(foguete_idFoguete);
CREATE INDEX idx_missao_relatorio ON missao(relatorio_idRelatorio);
CREATE INDEX idx_estacao_missao ON estacao(missao_idMissao);
CREATE INDEX idx_estacao_oxigenio ON estacao(oxigenio_idOxigenio);

