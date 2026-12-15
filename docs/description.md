# Description fonctionnelle

## Ce que la base doit permettre

La base stocke les cinémas de Dijon, leurs salles et leurs séances, avec le film projeté, le prix et les places vendues.
Elle doit permettre de savoir où et quand un film est projeté, et à quel prix.
Le gérant peut aussi consulter l'historique des séances pour savoir combien de places ont été vendues, par film ou par séance.

## Entités et règles métier

<!-- Une règle par ligne, écrite comme un gérant de cinéma la dirait. -->

5 entités : Cinéma, Salle, Genre, Film et Séance.

### Cinéma

- Un cinéma a un nom unique et une adresse.
- Un cinéma a une ou plusieurs salles.
- Un cinéma peut n'avoir aucune séance.

### Salle

- Une salle appartient à un seul cinéma.
- Deux salles d'un même cinéma n'ont pas le même nom, mais deux cinémas peuvent avoir une « Salle 1 ».
- Une salle a une capacité d'au moins 1 place.

### Genre

- Un genre a un nom unique.
- Un genre peut concerner plusieurs films.

### Film

- Un film a un titre unique, une durée (en minutes), une année de sortie et un seul genre.

### Séance

- Une séance a une date et une heure.
- Une séance projette un seul film, dans une seule salle.
- Un film peut avoir plusieurs séances, une salle aussi.
- Une salle ne commence pas deux séances au même moment.
- Une séance a toujours un prix connu, strictement supérieur à 0.
- Une séance a un nombre de places vendues, toujours connu, entre 0 et la capacité de la salle.
- Une séance passée n'est pas supprimée et on peut enregistrer les séances futures.

## Hypothèses (Mes Choix)

<!-- Ce que le sujet ne dit pas et que vous avez décidé. Une hypothèse = une
     phrase + pourquoi. Exemple : « Une séance ne projette qu'un film : les
     doubles programmes sont hors sujet. » -->

- Un cinéma a une adresse unique car un même bâtiment n'accueille qu'un seul cinéma.

- Une salle a une capacité d'au moins 1 place, car une salle sans siège n'a pas de sens et on ne pourrait pas calculer son taux de remplissage.

- Un genre a un nom unique, car on évite les doublons : un même genre ne doit exister qu'une seule fois.

- Un film n'a qu'un seul genre, car le sujet donne un seul genre à chaque film.

- Un film dure au moins 1 minute, car un film de 0 minute n'a pas de sens.

- Un film ne peut pas être sorti avant 1895, car c'est la date de la naissance du cinéma, avec la première projection publique des frères Lumière.

- Chaque film a un numéro (id_film) : les séances utilisent ce numéro, donc si on corrige un titre, on ne le change qu'une seule fois, dans la table Film.

- Le nombre de places vendues est toujours connu, car le cinéma compte chaque billet vendu : au minimum, il vaut 0.

- Le prix d'une séance est toujours connu et strictement supérieur à 0, car une séance n'est enregistrée qu'une fois son prix fixé, et elle n'est jamais gratuite.

## Limites connues

<!-- Ce que votre modèle ne gère pas (encore). -->

- La base n'oblige pas un cinéma à avoir au moins une salle, car le cinéma doit être créé avant ses salles.

- On peut vendre plus de places que la capacité d'une salle, car la capacité est dans la table Salle et la base ne peut pas la comparer aux places vendues de la séance.

- Deux séances peuvent se chevaucher dans une même salle (par exemple 20 h et 21 h pour un film de 2 h), car la base bloque seulement deux séances qui commencent à la même heure.

- Un film ne peut pas avoir plusieurs genres, alors qu'en vrai certains en ont plusieurs (comédie et drame, par exemple).

- On ne peut pas enregistrer une séance dont le prix n'est pas encore fixé, alors que le sujet prévoit des prix « à confirmer ».

- Un seul prix par séance (le prix plein) : pas de tarif réduit (étudiant, enfant…) ni de supplément pour les séances spéciales (3D, IMAX…).

- La version du film (VO ou VF) n'est pas enregistrée.
