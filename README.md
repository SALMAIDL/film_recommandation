\# Plateforme de recommandation hybride et explicable de films



Projet multidisciplinaire 2026-2027 – ENSA Khouribga



Système de recommandation de films qui combine le Deep Learning (Neural Collaborative Filtering) et l'ingénierie des connaissances (ontologie, graphe de connaissances, logique floue) pour proposer des recommandations personnalisées et expliquées.



\## Équipe



| Membre | Rôle |

|---|---|

| Nom 1 | Chef de projet / Big Data |

| Nom 2 | Ingénierie des connaissances |

| Nom 3 | Deep Learning |

| Nom 4 | Développement Web (JavaScript) |

| Nom 5 | DevOps / MLOps |



\## Domaine et données



\- \*\*MovieLens\*\* (GroupLens) : notes des utilisateurs — https://grouplens.org/datasets/movielens/

\- \*\*The Movies Dataset\*\* (Kaggle) : métadonnées, acteurs, réalisateurs, mots-clés — https://www.kaggle.com/datasets/rounakbanik/the-movies-dataset



Les données ne sont pas stockées sur GitHub (voir `.gitignore`).



\## Technologies



\- Big Data : Apache Spark, MongoDB

\- Deep Learning : Python, PyTorch / TensorFlow

\- Ingénierie des connaissances : Protégé (OWL), graphe de connaissances, logique floue

\- Web : React (front-end), Node.js (back-end)

\- DevOps / MLOps : Git, GitHub, Docker, GitHub Actions, MLflow



\## Structure du dépôt



```

film\_recommandation/

├── data/          données brutes et traitées (non versionnées)

├── etl/           scripts Spark (collecte et prétraitement)

├── notebooks/     exploration des données (EDA)

├── knowledge/     ontologie et règles d'inférence

├── model/         modèles de Deep Learning

├── backend/       API Node.js

├── frontend/      interface React

├── tests/         tests automatiques

└── docs/          rapport et diagrammes

```



\## Organisation Git



\- `main` : versions stables

\- `develop` : branche d'intégration

\- `feature/<nom>` : une branche par tâche, fusionnée par Pull Request



\## Installation



À compléter (Partie 5 : environnement Docker).

