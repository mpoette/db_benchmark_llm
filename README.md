# Benchmark RFE SFAR – base PostgreSQL

Export du 27/11/2026 : 12 tables, avec les données.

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
| `questions_simples` | 4 | 41 |
| `questions_complexes` | 4 | 261 |
| `reponses_simples` | 5 | 41 |
| `reponses_complexes` | 5 | 261 |
| `reponse_simple_reference` | 2 | 43 |
| `reponse_complexe_reference` | 2 | 316 |
| `tag_vignette` | 3 | 132 |
| `tag_question_simple` | 3 | 0 |
| `tag_question_complexe` | 3 | 3 |

Le schéma relationnel est dans `schema.mmd` (format Mermaid).
