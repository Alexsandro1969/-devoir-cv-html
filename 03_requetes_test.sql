-- 03_requetes_test.sql
-- Projet Tifosi - 10 requêtes de vérification avec objectif, SQL et résultat attendu.

USE tifosi;

-- 1. But : afficher la liste des noms des focaccias par ordre alphabétique croissant.
-- Résultat attendu : Américaine, Emmentalaccia, Gorgonzollaccia, Hawaienne, Mozaccia, Paysanne, Raclaccia, Tradizione
SELECT nom
FROM focaccia
ORDER BY nom ASC;

-- 2. But : afficher le nombre total d'ingrédients.
-- Résultat attendu : 25
SELECT COUNT(*) AS nombre_total_ingredients
FROM ingredient;

-- 3. But : afficher le prix moyen des focaccias.
-- Résultat attendu : 10.3750 (ou 10.38 selon l'arrondi d'affichage)
SELECT AVG(prix) AS prix_moyen_focaccias
FROM focaccia;

-- 4. But : afficher la liste des boissons avec leur marque, triée par nom de boisson.
-- Résultat attendu : Capri-sun/Coca-cola, Coca-cola original/Coca-cola, Coca-cola zéro/Coca-cola, Eau de source/Cristalline, Fanta citron/Coca-cola, Fanta orange/Coca-cola, Lipton Peach/Pepsico, Lipton zéro citron/Pepsico, Monster energy ultra blue/Monster, Monster energy ultra gold/Monster, Pepsi/Pepsico, Pepsi Max Zéro/Pepsico
SELECT b.nom AS boisson, m.nom AS marque
FROM boisson AS b
INNER JOIN marque AS m ON m.id_marque = b.id_marque
ORDER BY b.nom ASC;

-- 5. But : afficher la liste des ingrédients pour une Raclaccia.
-- Résultat attendu : Base Tomate, Raclette, Cresson, Ail, Champignon, Parmesan, Poivre.
SELECT i.nom AS ingredient, c.quantite
FROM focaccia AS f
INNER JOIN comprend AS c ON c.id_focaccia = f.id_focaccia
INNER JOIN ingredient AS i ON i.id_ingredient = c.id_ingredient
WHERE f.nom = 'Raclaccia'
ORDER BY i.nom ASC;

-- 6. But : afficher le nom et le nombre d'ingrédients pour chaque focaccia.
-- Résultat attendu : Mozaccia=10, Gorgonzollaccia=8, Raclaccia=7, Emmentalaccia=7, Tradizione=10, Hawaienne=9, Américaine=8, Paysanne=12.
SELECT f.nom AS focaccia, COUNT(c.id_ingredient) AS nombre_ingredients
FROM focaccia AS f
LEFT JOIN comprend AS c ON c.id_focaccia = f.id_focaccia
GROUP BY f.id_focaccia, f.nom
ORDER BY f.nom ASC;

-- 7. But : afficher le nom de la focaccia qui a le plus d'ingrédients.
-- Résultat attendu : Paysanne, 12 ingrédients.
SELECT f.nom AS focaccia, COUNT(c.id_ingredient) AS nombre_ingredients
FROM focaccia AS f
INNER JOIN comprend AS c ON c.id_focaccia = f.id_focaccia
GROUP BY f.id_focaccia, f.nom
HAVING COUNT(c.id_ingredient) = (
  SELECT MAX(nb_ingredients)
  FROM (
    SELECT COUNT(*) AS nb_ingredients
    FROM comprend
    GROUP BY id_focaccia
  ) AS stats
)
ORDER BY f.nom ASC;

-- 8. But : afficher la liste des focaccias qui contiennent de l'ail.
-- Résultat attendu : Gorgonzollaccia, Mozaccia, Paysanne, Raclaccia.
SELECT DISTINCT f.nom AS focaccia
FROM focaccia AS f
INNER JOIN comprend AS c ON c.id_focaccia = f.id_focaccia
INNER JOIN ingredient AS i ON i.id_ingredient = c.id_ingredient
WHERE i.nom = 'Ail'
ORDER BY f.nom ASC;

-- 9. But : afficher la liste des ingrédients inutilisés.
-- Résultat attendu : Salami, Tomate cerise.
SELECT i.nom AS ingredient_inutilise
FROM ingredient AS i
LEFT JOIN comprend AS c ON c.id_ingredient = i.id_ingredient
WHERE c.id_ingredient IS NULL
ORDER BY i.nom ASC;

-- 10. But : afficher la liste des focaccias qui n'ont pas de champignons.
-- Résultat attendu : Américaine, Hawaienne.
SELECT f.nom AS focaccia_sans_champignon
FROM focaccia AS f
WHERE NOT EXISTS (
  SELECT 1
  FROM comprend AS c
  INNER JOIN ingredient AS i ON i.id_ingredient = c.id_ingredient
  WHERE c.id_focaccia = f.id_focaccia
    AND i.nom = 'Champignon'
)
ORDER BY f.nom ASC;
