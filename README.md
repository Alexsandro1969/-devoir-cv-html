# Projet Tifosi - Base de données MySQL

Ce dossier contient les livrables SQL demandés pour l'exercice Tifosi.

## Contenu

- `01_creation_schema.sql` : création de la base `tifosi`, de l'utilisateur `tifosi`, des tables et des contraintes.
- `02_insertion_donnees.sql` : insertion des données de test issues des fichiers fournis.
- `03_requetes_test.sql` : les 10 requêtes de vérification avec l'objectif et le résultat attendu en commentaire.

## Ordre d'exécution recommandé

```bash
mysql -u root -p < 01_creation_schema.sql
mysql -u tifosi -p tifosi < 02_insertion_donnees.sql
mysql -u tifosi -p tifosi < 03_requetes_test.sql
```

Mot de passe pédagogique créé dans le script : `tifosi_password`.
À modifier avant toute utilisation réelle.

## Remarques

Les fichiers fournis semblent être nommés de façon inversée :

- `ingredient.xlsx` contient les focaccias, leurs prix et leurs ingrédients.
- `marque.xlsx` contient la liste des ingrédients.
- `focaccia.xlsx` contient les boissons et leurs marques.

Le fichier `boisson.xlsx` mentionné dans l'énoncé n'a pas été fourni séparément ; les boissons ont donc été reprises depuis `focaccia.xlsx`.
