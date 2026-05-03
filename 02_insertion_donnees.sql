-- 02_insertion_donnees.sql
-- Projet Tifosi - Insertion des données de test fournies

USE tifosi;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE achete;
TRUNCATE TABLE contient;
TRUNCATE TABLE menu;
TRUNCATE TABLE comprend;
TRUNCATE TABLE boisson;
TRUNCATE TABLE marque;
TRUNCATE TABLE focaccia;
TRUNCATE TABLE ingredient;
TRUNCATE TABLE client;
SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO ingredient (id_ingredient, nom) VALUES
  (1, 'Ail'),
  (2, 'Ananas'),
  (3, 'Artichaut'),
  (4, 'Bacon'),
  (5, 'Base Tomate'),
  (6, 'Base crème'),
  (7, 'Champignon'),
  (8, 'Chevre'),
  (9, 'Cresson'),
  (10, 'Emmental'),
  (11, 'Gorgonzola'),
  (12, 'Jambon cuit'),
  (13, 'Jambon fumé'),
  (14, 'Oeuf'),
  (15, 'Oignon'),
  (16, 'Olive noire'),
  (17, 'Olive verte'),
  (18, 'Parmesan'),
  (19, 'Piment'),
  (20, 'Poivre'),
  (21, 'Pomme de terre'),
  (22, 'Raclette'),
  (23, 'Salami'),
  (24, 'Tomate cerise'),
  (25, 'Mozarella');

INSERT INTO focaccia (id_focaccia, nom, prix) VALUES
  (1, 'Mozaccia', 9.80),
  (2, 'Gorgonzollaccia', 10.80),
  (3, 'Raclaccia', 8.90),
  (4, 'Emmentalaccia', 9.80),
  (5, 'Tradizione', 8.90),
  (6, 'Hawaienne', 11.20),
  (7, 'Américaine', 10.80),
  (8, 'Paysanne', 12.80);

INSERT INTO marque (id_marque, nom) VALUES
  (1, 'Coca-cola'),
  (2, 'Pepsico'),
  (3, 'Monster'),
  (4, 'Cristalline');

INSERT INTO boisson (id_boisson, nom, id_marque) VALUES
  (1, 'Coca-cola zéro', 1),
  (2, 'Coca-cola original', 1),
  (3, 'Fanta citron', 1),
  (4, 'Fanta orange', 1),
  (5, 'Capri-sun', 1),
  (6, 'Pepsi', 2),
  (7, 'Pepsi Max Zéro', 2),
  (8, 'Lipton zéro citron', 2),
  (9, 'Lipton Peach', 2),
  (10, 'Monster energy ultra gold', 3),
  (11, 'Monster energy ultra blue', 3),
  (12, 'Eau de source', 4);

INSERT INTO comprend (id_focaccia, id_ingredient, quantite) VALUES
  (1, 5, 200.00),
  (1, 25, 50.00),
  (1, 9, 20.00),
  (1, 13, 80.00),
  (1, 1, 2.00),
  (1, 3, 20.00),
  (1, 7, 40.00),
  (1, 18, 50.00),
  (1, 20, 1.00),
  (1, 16, 20.00),
  (2, 5, 200.00),
  (2, 11, 50.00),
  (2, 9, 20.00),
  (2, 1, 2.00),
  (2, 7, 40.00),
  (2, 18, 50.00),
  (2, 20, 1.00),
  (2, 16, 20.00),
  (3, 5, 200.00),
  (3, 22, 50.00),
  (3, 9, 20.00),
  (3, 1, 2.00),
  (3, 7, 40.00),
  (3, 18, 50.00),
  (3, 20, 1.00),
  (4, 6, 200.00),
  (4, 10, 50.00),
  (4, 9, 20.00),
  (4, 7, 40.00),
  (4, 18, 50.00),
  (4, 20, 1.00),
  (4, 15, 20.00),
  (5, 5, 200.00),
  (5, 25, 50.00),
  (5, 9, 20.00),
  (5, 12, 80.00),
  (5, 7, 80.00),
  (5, 18, 50.00),
  (5, 20, 1.00),
  (5, 16, 10.00),
  (5, 17, 10.00),
  (6, 5, 200.00),
  (6, 25, 50.00),
  (6, 9, 20.00),
  (6, 4, 80.00),
  (6, 2, 40.00),
  (6, 19, 2.00),
  (6, 18, 50.00),
  (6, 20, 1.00),
  (6, 16, 20.00),
  (7, 5, 200.00),
  (7, 25, 50.00),
  (7, 9, 20.00),
  (7, 4, 80.00),
  (7, 21, 40.00),
  (7, 18, 50.00),
  (7, 20, 1.00),
  (7, 16, 20.00),
  (8, 6, 200.00),
  (8, 8, 50.00),
  (8, 9, 20.00),
  (8, 21, 80.00),
  (8, 13, 80.00),
  (8, 1, 2.00),
  (8, 3, 20.00),
  (8, 7, 40.00),
  (8, 18, 50.00),
  (8, 20, 1.00),
  (8, 16, 20.00),
  (8, 14, 50.00);
