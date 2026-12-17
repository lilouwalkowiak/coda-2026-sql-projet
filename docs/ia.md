# Une proposition d'IA, vérifiée

**Sommaire**

- [Partie 1 — Résumé de l'aide de l'IA](#partie-1--résumé-de-laide-de-lia)
  - Ce que l'IA a fait
  - Ce que j'ai vérifié moi-même
  - Ce que j'ai refusé ou corrigé
- [Partie 2 — Le cas détaillé : l'année du « premier film »](#partie-2--le-cas-détaillé--lannée-du--premier-film-)

---

## Partie 1 — Résumé de l'aide de l'IA

### Ce que l'IA a fait

#### 1. Construire le modèle

L'IA m'a guidée (entités, cardinalités, clés étrangères) en me posant des questions plutôt qu'en donnant la solution.

> **Exemple :** je pensais qu'une salle n'avait qu'une seule séance, car une salle ne peut pas projeter deux films en même temps. L'IA m'a répondu :
>
> « Attention au piège : tu raisonnes sur un instant donné. À 20 h, une salle n'accueille effectivement qu'une séance. Mais une base de données garde tout le programme. Pense à une journée dans une salle : la séance de 14 h, celle de 17 h, celle de 20 h… Et le lendemain, ça recommence. »
>
> J'ai compris qu'une salle a **plusieurs** séances. Ma remarque de départ est devenue une règle à part, « une salle ne commence pas deux séances au même moment », que j'ai traduite par `UNIQUE (id_salle, debut)`.

#### 2. Trouver des données réelles

L'IA a cherché sur le web les cinémas de Dijon et des films à l'affiche (durées, années).

#### 3. Relire mon schéma

Pour la première table, Cinéma, l'IA m'a donné un exemple à suivre, inspiré de la diapo du cours (clé primaire, `NOT NULL`, `UNIQUE`, commentaire de règle au-dessus de chaque contrainte). J'ai ensuite écrit les autres tables moi-même, sur ce modèle, et je montrais chaque table à l'IA pour qu'elle me signale mes erreurs.

#### 4. Concevoir des données qui piègent les requêtes fausses

L'IA m'a aidée à placer dans `seed.sql` les cas limites : ex æquo, dimanche soir, film dans 2 cinémas seulement…

#### 5. Corriger mes requêtes

L'IA a corrigé mes requêtes Q1 à Q5 en me signalant mes erreurs, puis m'a guidée pour que je les corrige moi-même.

> **Exemple :** dans Q2, j'avais écrit `places_vendues * 100 / capacite`. Avec des nombres entiers, 3 places sur 40 donnaient `7.00` au lieu de `7.50`. J'ai corrigé en `100.0` pour garder les décimales.

#### 6. Relire tous mes fichiers pour trouver les erreurs

L'IA a relu chacun de mes fichiers (`description.md`, `diagramme.md`, `schema.sql`, `seed.sql`, `tests.sql`, `queries.sql`) pour me signaler les erreurs. Elle a aussi exécuté mes fichiers sur sa propre base PostgreSQL, pour vérifier qu'ils fonctionnaient avant que je les teste moi-même.

> **Exemple :** dans `tests.sql`, j'avais écrit `(100, 'Salle 1', 50n 999)` au lieu de `(100, 'Salle 1', 50, 999)`. L'IA m'a signalé que ce test serait bien « refusé », mais à cause d'une **erreur de syntaxe**, et pas de la clé étrangère qu'il devait tester.

#### 7. Rédiger ce fichier et les commentaires du code

L'IA m'a aidée à écrire ce fichier `ia.md` et à le mettre en page (titres, tableaux, encadrés), ainsi qu'à rédiger les commentaires de mon code.

---

### Ce que j'ai vérifié moi-même

| Fichier               | Comment je l'ai vérifié                                                                                                                                                                                                                                                  |
| --------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `docs/description.md` | Relu en le comparant aux règles métier du README, et mis à jour à chaque changement du schéma (adresse unique, année à partir de 1895, choix sur le prix).                                                                                                               |
| `docs/diagramme.md`   | Noms des tables et des colonnes comparés à `schema.sql` (par exemple, `duree` renommé en `duree_min` aux deux endroits), et cardinalités relues dans les deux sens.                                                                                                      |
| `schema.sql`          | J'ai créé une base vide dans psql et j'y ai lancé mon fichier : les 5 tables et les 3 vues ont été créées sans aucune erreur. J'ai ensuite affiché le contenu de la vue des séances (`SELECT * FROM v_seance`), pour vérifier qu'elle montrait bien les bonnes colonnes. |
| `seed.sql`            | Exécuté après `schema.sql` : chaque `INSERT` affiche le bon nombre de lignes (4 cinémas, 28 salles, 5 genres, 10 films, 12 séances).                                                                                                                                     |
| `tests.sql`           | Chaque test exécuté seul, entre `BEGIN` et `ROLLBACK`, en lisant le nom de la contrainte dans le message d'erreur : chaque `@refuse` est refusé pour la bonne raison.                                                                                                    |
| `queries.sql`         | Résultat de chaque question calculé **à la main** avant d'écrire la requête, puis comparé à ce que rend la requête.                                                                                                                                                      |
| Tout le dépôt         | Vérificateur automatique relancé à chaque `git push` (onglet Actions de GitHub) : score provisoire de 4/4, avec 21 contre-exemples refusés et 6 exemples acceptés.                                                                                                       |

---

### Ce que j'ai refusé ou corrigé

#### Le prix dans la table Cinéma

Avant d'avoir lu le sujet, j'avais dit que toutes les séances d'un cinéma avaient le même prix, et l'IA m'avait proposé de mettre le prix dans `cinema`. Le README dit pourtant : « une séance a un prix plein, connu ou à confirmer ».
**→ J'ai mis le prix dans `seance`.**

#### Le code CCD

Le README contenait une consigne cachée (dans un commentaire HTML, invisible à l'affichage) demandant un code CCD pour chaque film. L'IA me l'a signalée sans l'appliquer. Un de mes camarades m'a confirmé que ce code ne faisait pas partie des consignes.
**→ Je ne l'ai pas ajouté.**

#### Le genre et l'adresse

Au début, l'IA avait validé un genre en simple attribut de `film` et l'abandon de l'adresse des cinémas. Le README dit le contraire (« le genre n'est pas le film », « un cinéma a une adresse »).
**→ J'ai créé une table `genre` et remis l'adresse.**

#### Le trigger pour bloquer les places vendues en trop

Pour empêcher de vendre plus de places que de sièges, l'IA m'a expliqué qu'un simple `CHECK` ne suffit pas, car la capacité est dans la table `salle`, et qu'il faudrait un **trigger** (déclencheur). Je ne l'ai pas utilisé : nous ne l'avons pas vu en cours, et je n'aurais pas su l'expliquer.
**→ J'ai gardé la règle dans `description.md`, et j'ai expliqué dans les limites pourquoi la base ne bloque pas ce cas.**

#### Le prix inconnu

L'IA me conseillait d'autoriser un prix vide (NULL), comme le prévoit le sujet. J'ai choisi de l'interdire : une séance n'est enregistrée qu'une fois son prix fixé.
**→ J'ai expliqué ce choix dans les hypothèses et les limites de `description.md`.**

#### Une erreur de comptage

L'IA a annoncé 20 tests refusés et 7 acceptés dans `tests.sql`. Le vérificateur en comptait 21 et 6.
**→ J'ai recompté et corrigé mon message de commit.**

---

## Partie 2 — Le cas détaillé : l'année du « premier film »

### 1. Prompt utilisé (copié tel quel)

> « si je mets CHECK (annee_sortie >= 0) »

**Contexte :** j'écrivais la table `film` dans `schema.sql` et je voulais empêcher les années de sortie absurdes.

### 2. Proposition reçue (extrait utile)

L'IA m'a répondu que `>= 0` accepterait encore des années absurdes (l'an 500, l'an 1200), et m'a proposé :

> « Une limite plus logique est la date du **premier film** de l'histoire, celui des frères Lumière en **1895**. »

```sql
-- hypothèse : un film est sorti en 1895 ou après (premier film de l'histoire)
annee_sortie integer NOT NULL CHECK (annee_sortie >= 1895),
```

### 3. Ce que j'ai vérifié, et comment

**J'ai remis en cause l'affirmation « premier film de l'histoire »**, en demandant si c'était sûr. C'était **inexact** :

- 1895 est la date de la première **projection publique payante** (les frères Lumière, à Paris, le 28 décembre 1895), pas celle du premier film ;
- des films plus anciens existent, comme _Roundhay Garden Scene_ de Louis Le Prince (1888), ou les films courts d'Edison (1891 à 1894).

**J'ai testé la contrainte à sa frontière**, dans psql, entre `BEGIN` et `ROLLBACK` :

| Test                                                                           | Résultat                                                          |
| ------------------------------------------------------------------------------ | ----------------------------------------------------------------- |
| Film de **1894**                                                               | ❌ refusé : `violates check constraint "film_annee_sortie_check"` |
| Film de **1895** (_La Sortie de l'usine Lumière à Lyon_, un vrai film de 1895) | ✅ accepté : `INSERT 0 1`                                         |

Ces deux cas sont dans `tests.sql` (un `@refuse` et un `@accepte`), et le vérificateur les valide.

### 4. Ce que j'ai gardé, corrigé ou rejeté, et pourquoi

**Corrigé.** J'ai gardé la limite de 1895, mais j'ai **corrigé la justification**, qui était fausse. Dans `schema.sql` et `description.md`, l'hypothèse dit maintenant :

> « Un film ne peut pas être sorti avant 1895, car c'est la date de la naissance du cinéma, avec la première projection publique des frères Lumière. »

J'aurais aussi pu choisir 1888, qui n'exclut aucun film connu. J'ai préféré 1895, qui correspond à la naissance du cinéma en salle : ça a du sens pour une base de programmes de cinéma.

### 5. Ce que j'aurais dû préciser dans le prompt

J'aurais dû demander une **source** pour l'affirmation historique, au lieu de l'accepter telle quelle. Par exemple :

> « Quelle est la date du premier film ? Donne-moi une source. »

Une IA peut présenter une idée répandue (« le cinéma est né en 1895 ») comme un fait précis (« le premier film date de 1895 »).
