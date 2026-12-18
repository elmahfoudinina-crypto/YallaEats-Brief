-- Afficher le nom et le prix de tous les plats
SELECT nom, prix
FROM plat;
-- Afficher tous les plats avec toutes leurs colonnes
SELECT *
FROM plat;
-- Afficher les catégories sans doublons
SELECT DISTINCT categorie
FROM plat;
-- Afficher les plats de la catégorie Dessert
SELECT *
FROM plat
WHERE categorie = 'Dessert';
-- Afficher les plats dont le temps de préparation dépasse 45 minutes
SELECT *
FROM plat
WHERE temps_preparation > 45;
-- Afficher les plats dont le prix est entre 30 et 80 DH
SELECT *
FROM plat
WHERE prix BETWEEN 30 AND 80;
-- Afficher les plats dont le nom contient le mot poulet
SELECT *
FROM plat
WHERE nom ILIKE '%poulet%';
-- Afficher les plats appartenant aux catégories Tajine ou Dessert
SELECT *
FROM plat
WHERE categorie IN ('Tajine', 'Dessert');
-- Afficher les restaurants fermés de type healthy
SELECT *
FROM restaurant
WHERE ouvert = FALSE
AND type_cuisine = 'healthy';
-- Afficher les 3 plats les moins chers
SELECT nom, prix
FROM plat
ORDER BY prix ASC
LIMIT 5;
-- Afficher les plats du plus récent au plus ancien
SELECT nom, date_ajout
FROM plat
ORDER BY date_ajout DESC
LIMIT 6;
-- Afficher les plats Top 5 des plus commandés
SELECT nom, nombre_commandes
FROM plat
ORDER BY nombre_commandes DESC
LIMIT 5;
-- Trier les plats par catégorie puis par nom
SELECT nom, categorie
FROM plat
ORDER BY categorie ASC, nom ASC;
-- Compter le nombre total de plats
SELECT COUNT(*)
FROM plat;
-- Afficher le prix minimum et le prix maximum des plats
SELECT MIN(prix) AS prix_minimum,
       MAX(prix) AS prix_maximum
FROM plat;
-- Calculer le nombre total de commandes de tous les plats
SELECT SUM(nombre_commandes) AS total_commandes
FROM plat;
-- Calculer le nombre total des heures 
SELECT SUM(temps_preparation) AS total_heures
FROM plat;
-- Calculer le nombre total des heures en heures
SELECT SUM(temps_preparation) / 60.0 AS total_heures
FROM plat;
-- Calculer le nombre de plats par categorie
SELECT categorie, COUNT(*) AS nb_plats
FROM plat
GROUP BY categorie;
--Calculer commandes par catégorie de la plus à la moins commandée
SELECT categorie, SUM(nombre_commandes) AS total_commandes
FROM plat
GROUP BY categorie
ORDER BY total_commandes DESC;
-- Afficher les catégories qui contiennent au moins 3 plats
SELECT categorie, COUNT(*) AS nb_plats
FROM plat
GROUP BY categorie
HAVING COUNT(*) >= 3;
-- Afficher les restaurants qui proposent au moins 5 plats
SELECT restaurant_id, COUNT(*) AS nb_plats
FROM plat
GROUP BY restaurant_id
HAVING COUNT(*) >= 5;
