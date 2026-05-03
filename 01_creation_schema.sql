-- 01_creation_schema.sql
-- Projet Tifosi - Création de la base, de l'utilisateur et du schéma MySQL
-- Mot de passe pédagogique à modifier avant toute utilisation réelle.

CREATE DATABASE IF NOT EXISTS tifosi
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

CREATE USER IF NOT EXISTS 'tifosi'@'localhost' IDENTIFIED BY 'tifosi_password';
GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi'@'localhost';
FLUSH PRIVILEGES;

USE tifosi;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS achete;
DROP TABLE IF EXISTS contient;
DROP TABLE IF EXISTS comprend;
DROP TABLE IF EXISTS menu;
DROP TABLE IF EXISTS boisson;
DROP TABLE IF EXISTS marque;
DROP TABLE IF EXISTS focaccia;
DROP TABLE IF EXISTS ingredient;
DROP TABLE IF EXISTS client;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE ingredient (
  id_ingredient INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL,
  CONSTRAINT uq_ingredient_nom UNIQUE (nom)
) ENGINE=InnoDB;

CREATE TABLE focaccia (
  id_focaccia INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL,
  prix DECIMAL(5,2) NOT NULL,
  CONSTRAINT uq_focaccia_nom UNIQUE (nom),
  CONSTRAINT ck_focaccia_prix CHECK (prix > 0)
) ENGINE=InnoDB;

CREATE TABLE comprend (
  id_focaccia INT UNSIGNED NOT NULL,
  id_ingredient INT UNSIGNED NOT NULL,
  quantite DECIMAL(6,2) NOT NULL,
  PRIMARY KEY (id_focaccia, id_ingredient),
  CONSTRAINT ck_comprend_quantite CHECK (quantite > 0),
  CONSTRAINT fk_comprend_focaccia FOREIGN KEY (id_focaccia)
    REFERENCES focaccia (id_focaccia)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_comprend_ingredient FOREIGN KEY (id_ingredient)
    REFERENCES ingredient (id_ingredient)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE marque (
  id_marque INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL,
  CONSTRAINT uq_marque_nom UNIQUE (nom)
) ENGINE=InnoDB;

CREATE TABLE boisson (
  id_boisson INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL,
  id_marque INT UNSIGNED NOT NULL,
  CONSTRAINT uq_boisson_nom UNIQUE (nom),
  CONSTRAINT fk_boisson_marque FOREIGN KEY (id_marque)
    REFERENCES marque (id_marque)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE menu (
  id_menu INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL,
  prix DECIMAL(5,2) NOT NULL,
  id_focaccia INT UNSIGNED NOT NULL,
  CONSTRAINT uq_menu_nom UNIQUE (nom),
  CONSTRAINT ck_menu_prix CHECK (prix > 0),
  CONSTRAINT fk_menu_focaccia FOREIGN KEY (id_focaccia)
    REFERENCES focaccia (id_focaccia)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE contient (
  id_menu INT UNSIGNED NOT NULL,
  id_boisson INT UNSIGNED NOT NULL,
  PRIMARY KEY (id_menu, id_boisson),
  CONSTRAINT fk_contient_menu FOREIGN KEY (id_menu)
    REFERENCES menu (id_menu)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_contient_boisson FOREIGN KEY (id_boisson)
    REFERENCES boisson (id_boisson)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE client (
  id_client INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL,
  email VARCHAR(150) NOT NULL,
  code_postal VARCHAR(10) NOT NULL,
  CONSTRAINT uq_client_email UNIQUE (email)
) ENGINE=InnoDB;

CREATE TABLE achete (
  id_client INT UNSIGNED NOT NULL,
  id_menu INT UNSIGNED NOT NULL,
  date_achat DATE NOT NULL,
  PRIMARY KEY (id_client, id_menu, date_achat),
  CONSTRAINT fk_achete_client FOREIGN KEY (id_client)
    REFERENCES client (id_client)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_achete_menu FOREIGN KEY (id_menu)
    REFERENCES menu (id_menu)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
