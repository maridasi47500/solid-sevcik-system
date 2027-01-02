INSERT INTO bowing_categories (category_name) VALUES 
('Arpeggio on four strings');

-- Supposons que l'ID de la catégorie "Arpeggio on four strings" est 1.

-- Insertion des techniques directes (sans sous-catégorie)
INSERT INTO bowing_techniques (technique_name, category_id, subcategory_id) VALUES 
('Tout archet', 1, NULL),
('Moitié archet', 1, NULL),
('Staccato', 1, NULL),
('Du milieu archet', 1, NULL),
('Staccato piqué', 1, NULL),
('Legato', 1, NULL);

-- Insertion des sous-catégories (en supposant que l'ID de la sous-catégorie "Variantes en croches" est 1, etc.)
INSERT INTO bowing_subcategories (subcategory_name, category_id) VALUES 
('Variantes en croches', 1),
('Variantes en triplets', 1),
('Variantes en demi-croches', 1);

-- ----------------------------------------------------
-- Insertion des techniques liées aux sous-catégories :
-- ----------------------------------------------------

-- Sous-catégorie : Variantes en croches (ID subcategory_id = 1)
INSERT INTO bowing_techniques (technique_name, category_id, subcategory_id) VALUES 
('Avec un tiers de l''archet', 1, 1),
('Legato', 1, 1),
('Coups d''archet en doubles cordes', 1, 1);

-- Sous-catégorie : Variantes en triplets (ID subcategory_id = 2)
INSERT INTO bowing_techniques (technique_name, category_id, subcategory_id) VALUES 
('Avec peu d''archet', 1, 2),
('Coups d''archet', 1, 2),
('En doubles cordes', 1, 2);

-- Sous-catégorie : Variantes en demi-croches (ID subcategory_id = 3)
INSERT INTO bowing_techniques (technique_name, category_id, subcategory_id) VALUES 
('Du poignet', 1, 3),
('Croches pointées', 1, 3),
('Coups d''archet', 1, 3),
('Staccato', 1, 3),
('Sautiellé', 1, 3),
('Staccato sautillant', 1, 3),
('Accords sur 4 cordes', 1, 3);
INSERT INTO bowing_categories (category_name) VALUES 
('Développement poignet arpèges sur trois cordes'),
('Arpeggio on four strings');
INSERT INTO bowing_subcategories (subcategory_name, category_id) VALUES 
('Variantes en croches', 2),
('Variantes en triplets', 2),
('Variantes en demi-croches', 2);
-- Exemples pour "Développement poignet arpèges sur trois cordes" (Catégorie ID 1)
INSERT INTO bowing_techniques (technique_name, category_id, subcategory_id) VALUES 
('Tout archet', 1, NULL),
('Moitié archet', 1, NULL),
('Staccato', 1, NULL),
('Legato', 1, NULL);

-- Exemples pour "Arpeggio on four strings" (Catégorie ID 2) sans sous-catégorie directe
INSERT INTO bowing_techniques (technique_name, category_id, subcategory_id) VALUES 
('Staccato piqué', 2, NULL),
('Sautiollé', 2, NULL),
('Accords sur 4 cordes', 2, NULL);

-- Exemples rattachés à une sous-catégorie spécifique (ex: "Variantes en croches" ID 1)
INSERT INTO bowing_techniques (technique_name, category_id, subcategory_id) VALUES 
('Avec un tiers de l''archet', 2, 1),
('Legato', 2, 1),
('Coups d''archet en doubles cordes', 2, 1);
