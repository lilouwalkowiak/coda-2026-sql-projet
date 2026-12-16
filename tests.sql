-- =====================================================================
-- Cinémas de Dijon - contre-exemples
-- Chaque bloc commence par une ligne :
--     -- @refuse <libellé>    l'instruction doit être refusée par une contrainte
--     -- @accepte <libellé>   l'instruction doit être acceptée
-- Le vérificateur exécute chaque bloc après seed.sql, puis l'annule.
-- Au moins 6 @refuse, et des @accepte pour les cas limites valides.

-- =====================================================================
-- Les blocs s'appuient sur les données de seed.sql 

-- Les lignes ajoutées ont la clé primaire 100 : un numéro bien visible,
-- qui n'existe pas dans seed.sql. 
-- Ainsi, chaque @refuse est refusé par la règle qu'il teste, et pas par 
-- la clé primaire (sauf le test qui vise justement la clé primaire, avec l'id 1 déjà pris).

-- =====================================================================

-- ===== Cinéma =====

-- @refuse deux cinémas avec le même numéro
INSERT INTO cinema (id_cinema, nom, adresse) VALUES 
    (1, 'Nouveau Cinéma', '1 rue de la Liberté, 21000 Dijon');

-- @refuse un 2e cinéma avec le même nom
INSERT INTO cinema (id_cinema, nom, adresse) VALUES 
    (100, 'Pathé Dijon', '1 rue de la Liberté, 21000 Dijon');

-- @refuse un 2e cinéma avec la même adresse
INSERT INTO cinema (id_cinema, nom, adresse) VALUES 
    (100, 'Nouveau Cinéma', '12 Parvis de l''UNESCO, 21000 Dijon');

-- ===== Salle =====

-- @refuse une salle de 0 place
INSERT INTO salle (id_salle, nom, capacite, id_cinema) VALUES 
    (100, 'Salle 20', 0, 1);

-- @accepte une salle d'1 place
INSERT INTO salle (id_salle, nom, capacite, id_cinema) VALUES 
    (100, 'Salle 20', 1, 1);

-- @refuse une salle dans un cinéma qui n'existe pas
INSERT INTO salle (id_salle, nom, capacite, id_cinema) VALUES 
    (100, 'Salle 1', 50, 999);

-- @refuse deux salles avec le même nom dans le même cinéma
-- (le Pathé Dijon a déjà une « Salle 1 »)
INSERT INTO salle (id_salle, nom, capacite, id_cinema) VALUES 
    (100, 'Salle 1', 50, 1);

-- @accepte deux cinémas différents peuvent avoir une salle du même nom
-- (l'Olympia a déjà une « Salle 10 » : on en ajoute une autre à l'Eldorado)
INSERT INTO salle (id_salle, nom, capacite, id_cinema) VALUES 
    (100, 'Salle 10', 50, 4);

-- ===== Genre =====

-- @refuse deux genres avec le même nom
INSERT INTO genre (id_genre, nom) VALUES
    (100, 'Animation');

-- ===== Film =====

-- @refuse deux films avec le même titre
INSERT INTO film (id_film, titre, duree_min, annee_sortie, id_genre) VALUES
    (100, 'Dune 3', 120, 2026, 2);

-- @refuse un film sans année de sortie
INSERT INTO film (id_film, titre, duree_min, annee_sortie, id_genre) VALUES
    (100, 'The Amazing Spider Man 3', 100, NULL, 3);

-- @refuse un film sorti avant 1895
INSERT INTO film (id_film, titre, duree_min, annee_sortie, id_genre) VALUES
    (100, 'Film 1894', 100, 1894, 5);

-- @accepte un film sorti en 1895
INSERT INTO film (id_film, titre, duree_min, annee_sortie, id_genre) VALUES
    (100, 'La Sortie de l''usine Lumière à Lyon', 2, 1895, 5);

-- @refuse un film de 0 minute
INSERT INTO film (id_film, titre, duree_min, annee_sortie, id_genre) VALUES
    (100, 'Film 0 minute', 0, 2026, 1);

-- @accepte un film d'1 minute
INSERT INTO film (id_film, titre, duree_min, annee_sortie, id_genre) VALUES
    (100, 'Film 1 minute', 1, 2026, 1);

-- @refuse un film avec un genre qui n'existe pas
INSERT INTO film (id_film, titre, duree_min, annee_sortie, id_genre) VALUES
    (100, 'Film sans genre', 100, 2026, 999);

-- ===== Séance =====

-- @refuse une séance sans date et heure de début
INSERT INTO seance (id_seance, debut, prix, places_vendues, id_salle, id_film) VALUES 
    (100, NULL, 9.50, 10, 2, 1);

-- @refuse une séance à prix inconnu
INSERT INTO seance (id_seance, debut, prix, places_vendues, id_salle, id_film) VALUES 
    (100, '2027-02-01 20:00', NULL, 10, 2, 1);

-- @refuse une séance à 0 €
INSERT INTO seance (id_seance, debut, prix, places_vendues, id_salle, id_film) VALUES 
    (100, '2027-02-01 20:00', 0, 10, 2, 1);

-- @refuse une séance à prix négatif
INSERT INTO seance (id_seance, debut, prix, places_vendues, id_salle, id_film) VALUES 
    (100, '2027-02-01 20:00', -5.00, 10, 2, 1);

-- @accepte une séance à 0,01 €
INSERT INTO seance (id_seance, debut, prix, places_vendues, id_salle, id_film) VALUES 
    (100, '2027-02-01 20:00', 0.01, 10, 2, 1);

-- @refuse une séance sans nombre de places vendues
INSERT INTO seance (id_seance, debut, prix, places_vendues, id_salle, id_film) VALUES 
    (100, '2027-02-01 20:00', 9.50, NULL, 2, 1);

-- @refuse une séance avec -2 places vendues (places vendues négatives)
INSERT INTO seance (id_seance, debut, prix, places_vendues, id_salle, id_film) VALUES 
    (100, '2027-02-01 20:00', 9.50, -2, 2, 1);

-- @accepte une séance avec 0 place vendue
INSERT INTO seance (id_seance, debut, prix, places_vendues, id_salle, id_film) VALUES 
    (100, '2027-02-01 20:00', 9.50, 0, 2, 1);

-- @refuse une séance dans une salle qui n'existe pas
INSERT INTO seance (id_seance, debut, prix, places_vendues, id_salle, id_film) VALUES 
    (100, '2027-02-01 20:00', 9.50, 10, 999, 1);

-- @refuse une séance avec un film qui n'existe pas
INSERT INTO seance (id_seance, debut, prix, places_vendues, id_salle, id_film) VALUES 
    (100, '2027-02-01 20:00', 9.50, 10, 2, 999);

-- @refuse deux séances au même moment dans la même salle
-- (deux films différents, le 1er février à 20 h, tous les deux en salle 2)
INSERT INTO seance (id_seance, debut, prix, places_vendues, id_salle, id_film) VALUES 
    (100, '2027-02-01 20:00', 9.50, 10, 2, 1),
    (101, '2027-02-01 20:00', 9.50, 10, 2, 3);