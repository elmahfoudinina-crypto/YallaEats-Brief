INSERT INTO restaurant(
  nom,
  pseudo_gerant,
  type_cuisine,
  ouvert
)
VALUES
('Dar Tajine','chef_amine','marocaine',TRUE),
('Pizza Medina','luigi_m','italienne',TRUE),
('Green Bowl','sara_fit','healthy',FALSE),
('Sweet Corner','sara_sweet','dessert',TRUE),
('chinese bae','Hojun_bae','streetfood',TRUE);

INSERT INTO plat(
  nom,
  categorie,
  prix,
  temps_preparation,
  calories,
  nombre_commandes,
  date_ajout,
  restaurant_id
)
VALUES
('Pizza Margherita','Pizza',55.00,20,800,200,'2026-09-02',22),
('Tajine poulet olives', 'Tajine', 85.00, 55, 700, 150, '2026-06-15', 21),
('Couscous poulet', 'Couscous', 90.00, 60, 800, 180, '2026-07-10', 21),
('Pastilla poulet', 'Pastilla', 75.00, 45, 650, 90, '2026-07-20', 21),
('Tajine viande', 'Tajine', 110.00, 70, 900, 75, '2026-08-05', 21),
('Harira marocaine', 'Soupe', 25.00, 20, 250, 200, '2026-08-12', 21),

('Pizza poulet', 'Pizza', 65.00, 25, 850, 130, '2026-08-18', 22),
('Pizza quatre fromages', 'Pizza', 80.00, 30, 950, 110, '2026-09-05', 22),
('Burger poulet', 'Burger', 55.00, 20, 700, 160, '2026-09-12', 22),
('Burger classique', 'Burger', 60.00, 25, 750, 140, '2026-09-20', 22),
('Pizza végétarienne', 'Pizza', 70.00, 25, 650, 95, '2026-10-02', 22),

('Salade César', 'Salade', 45.00, 15, 350, 80, '2026-10-10', 23),
('Salade poulet', 'Salade', 50.00, 15, 400, 120, '2026-10-15', 23),
('Bowl quinoa', 'Healthy', 65.00, 20, 450, 60, '2026-11-01', 23),
('Jus orange', 'Boisson', 20.00, 5, 120, 210, '2026-11-08', 23),
('Smoothie fraise', 'Boisson', 30.00, 10, 180, 100, '2026-11-15', 23),

('Tiramisu', 'Dessert', 35.00, 15, 400, 90, '2026-12-01', 24),
('Tajine légumes', 'Tajine', 60.00, 40, 500, 65, '2026-08-20', 21),
('Cheesecake', 'Dessert', 40.00, 20, 450, 70, '2026-12-05', 24),
('Fondant chocolat', 'Dessert', 45.00, 20, 500, 85, '2026-12-10', 24);