# Diagramme

<!-- Diagramme entité-relation en Mermaid (rendu par GitHub). -->

```mermaid
erDiagram
    CINEMA ||--o{ SALLE : "possède"
    SALLE ||--o{ SEANCE : "accueille"
    FILM ||--o{ SEANCE : "est projeté dans"
    GENRE ||--o{ FILM : "classe"

    CINEMA {
        int id_cinema PK
        text nom
        text adresse
    }

    SALLE {
        int id_salle PK
        text nom
        int capacite
        int id_cinema FK
    }

    GENRE {
        int id_genre PK
        text nom
    }

    FILM {
        int id_film PK
        text titre
        int duree_min
        int annee_sortie
        int id_genre FK
    }

    SEANCE {
        int id_seance PK
        timestamp debut
        numeric prix
        int places_vendues
        int id_salle FK
        int id_film FK
    }
```

## Cardinalités

<!-- Lisez chaque relation dans les deux sens, en français. -->

- Un cinéma possède 0 ou plusieurs (0,n) salles. (La règle métier demande au moins une salle, mais la base ne peut pas l'imposer.)
- Une salle appartient à 1 seul cinéma (1,1).

- Une salle accueille 0 ou plusieurs (0,n) séances (une salle qui vient d'ouvrir n'en a pas encore).
- Une séance a lieu dans 1 seule salle (1,1).

- Un film est projeté dans 0 ou plusieurs (0,n) séances (un film peut ne pas être programmé).
- Une séance projette 1 seul film (1,1).

- Un genre classe 0 ou plusieurs (0,n) films (un genre peut n'avoir encore aucun film).
- Un film a 1 seul genre (1,1).
