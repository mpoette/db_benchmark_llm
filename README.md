# Benchmark RFE SFAR – base PostgreSQL

Version simplifiée du 27/11/2026 : 8 tables, avec les données.

## Démarrer

Prérequis : Docker Desktop (ou Docker + Docker Compose).

```bash
docker compose up -d
```

Au premier démarrage, PostgreSQL exécute dans l'ordre les fichiers de `init/` :
`01_schema.sql` (tables et clés), `02_donnees.sql` (données CSV) et `03_sequences.sql` (compteurs d’ID).

- Base : `benchmark` sur `localhost:5432`, utilisateur `benchmark`, mot de passe `benchmark`
- Interface web (Adminer) : http://localhost:8080 (système « PostgreSQL », serveur `db`)

Connexion Python :

```python
from sqlalchemy import create_engine
engine = create_engine("postgresql+psycopg2://benchmark:benchmark@localhost:5432/benchmark")
```

## Réinitialiser

Les scripts d'initialisation ne s'exécutent que sur une base vide :

```bash
docker compose down -v   # supprime le volume de données
docker compose up -d
```

## Sans Docker

```bash
createdb benchmark
psql -d benchmark -f init/01_schema.sql
```

(les données : remplacer dans `02_donnees.sql` le chemin `/docker-entrypoint-initdb.d/data/` par le chemin local des CSV et utiliser `\copy` à la place de `COPY`)

## Tables

| Table | Colonnes | Lignes |
|---|---|---|
| `vignettes` | 2 | 58 |
| `tag` | 2 | 15 |
| `references_reco` | 7 | 94 |
| `questions` | 5 | 302 |
| `reponses` | 7 | 302 |
| `reponse_reference` | 2 | 359 |
| `tag_vignette` | 3 | 132 |
| `tag_question` | 3 | 3 |

Le schéma relationnel est dans `schema.mmd` (format Mermaid).

## Questions et réponses

Toutes les questions sont dans `questions`, avec un champ `response_type` :

| `response_type` | Champ de réponse | Colonne de `reponses` | Questions |
|---|---|---|---|
| `text` | champ libre | `reponse_text` | 261 |
| `bool` | booléen (vrai / faux, 1 / 0) | `reponse_bool` | 30 |
| `qroc` | réponse courte | `reponse_qroc` | 11 |

Chaque réponse remplit une seule de ces trois colonnes (contrainte `reponses_une_valeur_check`).
La modalité indique le champ qui retient la réponse, non sa longueur ni sa nature : les 261
réponses du champ libre sont majoritairement brèves et fermées (oui ou non, niveaux de risque,
délais, conduites énumérées ; médiane de 6 mots), tandis que les 11 réponses courtes en
comptent certaines d'une cinquantaine de mots. Les modalités fermées (30 booléennes, 11 courtes)
se concentrent dans le domaine de l'antibioprophylaxie ; le champ libre retient ailleurs des
réponses de nature fermée.
Le champ `justification` existe pour toutes les réponses, quel que soit le type.

Exemple : la réponse attendue de chaque question, quel que soit son type.

```sql
SELECT q.question_id, q.response_type, q.texte_question,
       COALESCE(r.reponse_text, r.reponse_qroc, r.reponse_bool::text) AS reponse,
       r.justification
FROM questions q
JOIN reponses r USING (question_id)
ORDER BY q.question_id;
```

## Changements par rapport à la version à 12 tables

| Avant | Après |
|---|---|
| `questions_simples` + `questions_complexes` | `questions` (+ `response_type`) |
| `reponses_simples` + `reponses_complexes` | `reponses` (`reponse` devient `reponse_text`) |
| `reponse_simple_reference` + `reponse_complexe_reference` | `reponse_reference` |
| `tag_question_simple` + `tag_question_complexe` | `tag_question` |
| `qs_id`, `rs_id` | `question_id`, `reponse_id` |

Correspondance des identifiants :
- anciennes questions et réponses complexes : identifiants inchangés (1 à 261) ;
- anciennes questions et réponses simples : ancien identifiant + 261 (1 à 41 deviennent 262 à 302).

`vignettes`, `tag`, `references_reco` et `tag_vignette` n'ont pas changé.
