-- =====================================================================
-- Cinémas de Dijon - requêtes
-- Une seule requête SELECT après chaque marqueur « -- Qn ». Ne changez
-- ni les marqueurs ni les noms de colonnes demandés.
-- Semaine de référence : du lundi 11 au dimanche 17 janvier 2027.
-- =====================================================================

-- Q1 Séances de la semaine et prix moyen, pour chaque cinéma (cinema, nb_seances, prix_moyen)

-- à la main (séances du 11 au 17 janvier, les n° 6 et 7 sont hors semaine) :
--   Pathé Dijon : séances 1, 4, 5, 8, 11 -> 5 séances, (9.50 x 4 + 7.50) / 5 = 9.10
--   Olympia     : séances 2, 9, 12       -> 3 séances, (7.50 + 9.50 x 2) / 3 = 8.83
--   Le Darcy    : séances 3, 10          -> 2 séances, (7.50 + 4.50) / 2     = 6.00
--   Eldorado    : aucune séance          -> 0 séance,  prix moyen NULL
-- Attendu : 4 lignes, dont Eldorado | 0 | NULL
SELECT c.nom AS cinema, COUNT(s.id_seance) AS nb_seances, ROUND(AVG(s.prix), 2) AS prix_moyen
FROM cinema c 
LEFT JOIN salle sa ON sa.id_cinema = c.id_cinema
LEFT JOIN seance s ON s.id_salle = sa.id_salle
AND s.debut >= '2027-01-11'
AND s.debut < '2027-01-18'
GROUP BY c.id_cinema, c.nom
ORDER BY c.nom;


-- =====================================================================
-- Q2 Séance la moins remplie, ex æquo compris (cinema, salle, film, debut, taux_remplissage)

-- à la main : taux = places vendues x 100 / capacité, séances de la semaine seulement.
--   Le plus petit taux est 10 %, pour deux séances à égalité :
--   n° 8 : 1 / 10 = 10 %   et   n° 9 : 2 / 20 = 10 %
-- Attendu : 2 lignes
--   Pathé Dijon | Salle 6 | Changer l'eau des fleurs | 2027-01-14 18:00 | 10.00
--   Olympia     | Salle 3 | Le Parrain               | 2027-01-15 20:30 | 10.00
SELECT c.nom AS cinema, sa.nom AS salle, f.titre AS film, s.debut, 
ROUND(s.places_vendues * 100.0 / sa.capacite, 2) AS taux_remplissage
FROM seance s 
INNER JOIN film f ON f.id_film = s.id_film
INNER JOIN salle sa ON sa.id_salle = s.id_salle
INNER JOIN cinema c ON c.id_cinema = sa.id_cinema
WHERE s.debut >= '2027-01-11'
AND s.debut < '2027-01-18'
ORDER BY taux_remplissage
FETCH FIRST 1 ROWS WITH TIES;

-- =====================================================================
-- Q3 Films projetés dans au moins 3 cinémas (film, nb_cinemas)

-- à la main : on compte les cinémas différents, pas les séances.
--   Avengers : séances 1, 2, 3 -> Pathé, Olympia, Darcy -> 3 cinémas
--   Dune 3   : séances 4, 11, 12 -> Pathé, Pathé, Olympia -> 2 cinémas
--   les autres films : 1 cinéma chacun
-- Attendu : une ligne 
-- Avengers: Doomsday | 3
SELECT f.titre AS film, COUNT(DISTINCT sa.id_cinema) AS nb_cinemas
FROM seance s
INNER JOIN salle sa ON sa.id_salle = s.id_salle
INNER JOIN film f   ON f.id_film = s.id_film
WHERE s.debut >= '2027-01-11'
  AND s.debut <  '2027-01-18'
GROUP BY f.titre
HAVING COUNT (DISTINCT sa.id_cinema) >= 3
ORDER BY nb_cinemas DESC, film;


-- =====================================================================
-- Q4 Films sans aucune séance de la semaine à moins de 7 € (film)
-- La liste des films qui n'ont aucune séance à moins de 7 € pendant la semaine du 11 au 17 janvier.

-- à la main : un seul film a une séance de la semaine à moins de 7 € :
--   Retour vers le futur (séance 10, 4.50 €) -> exclu.
--   Les films sans séance dans la semaine restent dans le résultat
--   (Astérix, Mon beau-père, ma belle-fille et moi, Hunger Games, Metropolis).
-- Attendu : 9 lignes, tous les films sauf Retour vers le futur.
SELECT f.titre AS film
FROM film f 
WHERE NOT EXISTS (
    SELECT 1 FROM seance s
    WHERE s.id_film = f.id_film
    AND s.prix < 7
    AND s.debut >= '2027-01-11'
    AND s.debut < '2027-01-18'
);


-- =====================================================================
-- Q5 Top 3 des films par places vendues, ex æquo compris (film, places_vendues)

-- à la main (séances de la semaine seulement) :
--   Avengers : 30 + 80 + 40 = 150 ; Dune 3 : 100 + 20 + 20 = 140 ;
--   Taxi Driver : 8 ; Retour vers le futur : 8 ; 
--   Le Parrain : 2 ; Changer l'eau des fleurs : 1
-- Attendu : 4 lignes (égalité à la 3e place)
--  Avengers: Doomsday | 150
--  Dune 3 | 140
--  Taxi Driver | 8
--  Retour vers le futur | 8
SELECT f.titre AS film, SUM(s.places_vendues) AS places_vendues
FROM seance s
INNER JOIN film f ON f.id_film = s.id_film
WHERE s.debut >= '2027-01-11'
  AND s.debut <  '2027-01-18'
GROUP BY f.titre
ORDER BY places_vendues DESC
FETCH FIRST 3 ROWS WITH TIES;


