-- =====================================================================
-- Cinémas de Dijon - données
-- Exécuté juste après schema.sql. Privilégiez les cas métier (voir le
-- README) plutôt que le volume.
-- =====================================================================
INSERT INTO cinema (id_cinema, nom, adresse) VALUES
    (1, 'Pathé Dijon', '12 Parvis de l''UNESCO, 21000 Dijon'),
    (2, 'Olympia', '16 Avenue Maréchal Foch, 21000 Dijon'),
    (3, 'Le Darcy', '8 Place Darcy, 21000 Dijon'),
    (4, 'Eldorado', '21 rue Alfred de Musset, 21000 Dijon');

INSERT INTO salle (id_salle, nom, capacite, id_cinema) VALUES
    (1, 'Salle 1', 100, 1),
    (2, 'Salle 2', 50, 1),
    (3, 'Salle 3', 20, 1),
    (4, 'Salle 4', 40, 1),
    (5, 'Salle 5', 80, 1),
    (6, 'Salle 6', 10, 1),
    (7, 'Salle 7', 60, 1),
    (8, 'Salle 8', 30, 1),
    (9, 'Salle 9', 50, 1),
    (10, 'Salle 1', 50, 2),
    (11, 'Salle 2', 100, 2),
    (12, 'Salle 3', 20, 2),
    (13, 'Salle 4', 40, 2),
    (14, 'Salle 5', 10, 2),
    (15, 'Salle 6', 80, 2),
    (16, 'Salle 7', 30, 2),
    (17, 'Salle 8', 60, 2),
    (18, 'Salle 9', 20, 2),
    (19, 'Salle 10', 50, 2),
    (20, 'Salle 1', 40, 3),
    (21, 'Salle 2', 20, 3),
    (22, 'Salle 3', 100, 3),
    (23, 'Salle 4', 10, 3),
    (24, 'Salle 5', 50, 3),
    (25, 'Salle 6', 30, 3),
    (26, 'Salle 1', 50, 4),
    (27, 'Salle 2', 20, 4),
    (28, 'Salle 3', 10, 4);

INSERT INTO genre (id_genre, nom) VALUES
    (1, 'Animation'),
    (2, 'Science-fiction'),
    (3, 'Action'),
    (4, 'Comédie'),
    (5, 'Drame');

INSERT INTO film (id_film, titre, duree_min, annee_sortie, id_genre) VALUES
    (1, 'Dune 3', 150, 2026, 2),
    (2, 'Avengers: Doomsday', 150, 2026, 3),
    (3, 'Changer l''eau des fleurs', 132, 2026, 5),
    (4, 'Astérix : Le Royaume de Nubie', 88, 2026, 1),
    (5, 'Mon beau-père, ma belle-fille et moi', 105, 2026, 4),
    (6, 'Hunger Games : Lever de soleil sur la moisson', 158, 2026, 2),
    (7, 'Taxi Driver', 114, 1976, 5),
    (8, 'Metropolis', 150, 1927, 2),
    (9, 'Le Parrain', 175, 1972, 5),
    (10, 'Retour vers le futur', 116, 1985, 2);


INSERT INTO seance (id_seance, debut, prix, places_vendues, id_salle, id_film) VALUES
    -- cas : Avengers projeté dans 3 cinémas différents dans la semaine
    -- (Pathé, Olympia, Darcy)
    (1, '2027-01-12 20:00', 9.50, 30, 1, 2),
    (2, '2027-01-13 14:00', 7.50, 80, 11, 2),
    (3, '2027-01-16 16:00', 7.50, 40, 24, 2),
    -- cas : séance complète dans la semaine
    (4, '2027-01-11 21:00', 9.50, 100, 1, 1),
    -- cas : séance le dimanche 17 janvier après 20 h
    (5, '2027-01-17 22:00', 7.50, 8, 4, 7),
    -- cas : séance avant la semaine
    (6, '2027-01-01 10:00', 7.50, 40, 15, 5),
    -- cas : séance après la semaine
    (7, '2027-01-19 14:00', 9.50, 30, 1, 2),
    -- cas : deux séances ex æquo au taux de remplissage le plus bas (10 %)
    (8, '2027-01-14 18:00', 9.50, 1, 6, 3),
    (9, '2027-01-15 20:30', 9.50, 2, 12, 9),
    -- cas : séance à moins de 7 € dans la semaine (Q4)
    -- à égalité avec Taxi Driver (3e place de Q5)
    (10, '2027-01-13 10:00', 4.50, 8, 20, 10),
    -- cas : Dune 3 a 3 séances dans la semaine (n° 4, 11 et 12),
    -- mais dans 2 cinémas seulement (Pathé deux fois, Olympia) :
    -- ne doit pas apparaître dans Q3
    (11, '2027-01-15 14:00', 9.50, 20, 5, 1),
    (12, '2027-01-16 20:00', 9.50, 20, 15, 1);