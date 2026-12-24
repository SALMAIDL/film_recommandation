\# Document d'analyse des exigences



Projet : Plateforme de recommandation hybride et explicable de films

Version : 1.0 – Date : JJ/MM/2026



\## 1. Objet du document



Ce document décrit les exigences fonctionnelles et non fonctionnelles de la plateforme, à partir du cahier des charges du projet multidisciplinaire 2026-2027. Chaque exigence a un identifiant unique, utilisé dans les tests et le rapport.



\## 2. Périmètre



La plateforme recommande des films à ses utilisateurs. Elle combine :

\- un modèle de Deep Learning (Neural Collaborative Filtering) qui apprend à partir des notes ;

\- une base de connaissances (ontologie, graphe de connaissances, règles d'inférence, logique floue) qui enrichit et explique les recommandations.



Données utilisées : MovieLens (notes, tags) et The Movies Dataset (métadonnées, acteurs, réalisateurs, mots-clés).



Hors périmètre : streaming vidéo, paiement, application mobile native.



\## 3. Acteurs



| Acteur | Description |

|---|---|

| Visiteur | Personne non connectée, peut parcourir le catalogue |

| Utilisateur | Personne inscrite et connectée, note des films et reçoit des recommandations |

| Administrateur | Gère les données, lance le réentraînement, suit les performances |

| Système de réentraînement | Processus automatique qui met à jour le modèle |



\## 4. Exigences fonctionnelles



\### 4.1 Gestion des données (module Big Data)



| ID | Exigence | Priorité |

|---|---|---|

| EF-01 | Le système importe des fichiers CSV volumineux (films, utilisateurs, notes, tags, métadonnées). | Haute |

| EF-02 | Le système nettoie les données : doublons, valeurs manquantes, lignes corrompues, formats incorrects. | Haute |

| EF-03 | Le système fusionne les sources MovieLens et The Movies Dataset grâce au fichier de liens (movieId ↔ tmdbId). | Haute |

| EF-04 | Le traitement des données est réalisé avec Apache Spark à travers un pipeline ETL. | Haute |

| EF-05 | Le système stocke les données traitées (Parquet et MongoDB) et les met à disposition des autres modules. | Haute |

| EF-06 | Le système produit les jeux d'entraînement, de validation et de test pour les modèles. | Haute |

| EF-07 | Le système calcule des statistiques sur les préférences et comportements des utilisateurs (genres préférés, activité, note moyenne). | Haute |

| EF-08 | Le système peut intégrer de nouvelles notes pour le réentraînement. | Moyenne |



\### 4.2 Ingénierie des connaissances



| ID | Exigence | Priorité |

|---|---|---|

| EF-09 | Le système dispose d'une ontologie (OWL, conçue dans Protégé) des concepts Film, Genre, Réalisateur, Acteur, Mot-clé, Utilisateur, Note. | Haute |

| EF-10 | L'ontologie définit les relations sémantiques : aPourGenre, réaliséPar, joueDans, aNoté, apprécieGenre, etc. | Haute |

| EF-11 | Le système construit un graphe de connaissances reliant les films, leurs caractéristiques et les préférences des utilisateurs. | Haute |

| EF-12 | Le système applique des règles d'inférence pour déduire de nouvelles relations (ex. : un utilisateur qui note ≥ 4 plusieurs films d'un réalisateur apprécie ce réalisateur). | Haute |

| EF-13 | Le système représente les préférences graduelles avec la logique floue (intérêt faible, moyen, élevé pour un genre). | Haute |

| EF-14 | Le système extrait des informations complémentaires des descriptions et des tags par traitement du langage naturel (NLP). | Basse |



\### 4.3 Deep Learning et recommandation



| ID | Exigence | Priorité |

|---|---|---|

| EF-15 | Le système entraîne un modèle de recommandation de Deep Learning (Neural Collaborative Filtering ou modèle à embeddings). | Haute |

| EF-16 | Le système combine les prédictions du modèle et les scores de la base de connaissances (approche hybride). | Haute |

| EF-17 | Le système génère pour chaque utilisateur une liste de N films recommandés (Top-N), sans les films déjà notés. | Haute |

| EF-18 | Le système évalue les modèles avec des métriques adaptées : RMSE, MAE, Precision@K, Recall@K, NDCG@K. | Haute |

| EF-19 | Le système compare les performances de l'approche hybride avec celles d'un modèle non hybride. | Haute |

| EF-20 | Le système propose des recommandations à un nouvel utilisateur à partir des genres choisis à l'inscription (démarrage à froid). | Moyenne |



\### 4.4 Explicabilité



| ID | Exigence | Priorité |

|---|---|---|

| EF-21 | Chaque recommandation est accompagnée d'une explication en langage naturel (ex. : « Recommandé car il appartient à votre genre préféré et partage le réalisateur d'un film que vous avez apprécié »). | Haute |

| EF-22 | L'utilisateur peut consulter les critères principaux ayant contribué à une recommandation et leur poids. | Haute |

| EF-23 | Les explications sont cohérentes avec les données réellement utilisées par le système. | Haute |



\### 4.5 Interface Web (JavaScript)



| ID | Exigence | Priorité |

|---|---|---|

| EF-24 | Un visiteur peut créer un compte ; un utilisateur peut se connecter et se déconnecter. | Haute |

| EF-25 | L'utilisateur peut parcourir le catalogue, rechercher un film par titre et filtrer par genre ou par année. | Haute |

| EF-26 | L'utilisateur peut consulter la fiche d'un film (affiche, résumé, genres, réalisateur, acteurs, note moyenne). | Haute |

| EF-27 | L'utilisateur peut indiquer ses genres préférés. | Haute |

| EF-28 | L'utilisateur peut noter un film et modifier sa note. | Haute |

| EF-29 | L'utilisateur voit ses recommandations personnalisées sous forme de liste ou de fiches. | Haute |

| EF-30 | L'utilisateur voit l'explication de chaque recommandation. | Haute |

| EF-31 | L'utilisateur peut consulter l'historique de ses notes. | Moyenne |

| EF-32 | L'utilisateur peut indiquer qu'une recommandation ne lui plaît pas (retour négatif). | Basse |

| EF-33 | Un tableau de bord administrateur affiche les statistiques et les performances du modèle. | Moyenne |



\### 4.6 API



| ID | Exigence | Priorité |

|---|---|---|

| EF-34 | Une API Node.js assure la communication entre l'interface, le service de recommandation et la base de connaissances. | Haute |

| EF-35 | Un service Python expose le modèle hybride (endpoints de recommandation et d'explication). | Haute |



\### 4.7 DevOps / MLOps



| ID | Exigence | Priorité |

|---|---|---|

| EF-36 | Le code source est géré avec Git et GitHub. | Haute |

| EF-37 | Chaque composant est conteneurisé avec Docker ; l'ensemble se lance avec Docker Compose. | Haute |

| EF-38 | Un pipeline CI/CD (GitHub Actions) exécute automatiquement les tests, construit les images et déploie l'application. | Haute |

| EF-39 | Les expérimentations (paramètres, métriques, modèles) sont suivies et versionnées avec MLflow. | Haute |

| EF-40 | Le système surveille ses performances (temps de réponse, erreurs, qualité des recommandations). | Haute |

| EF-41 | Le modèle peut être réentraîné à partir de nouvelles données, puis la nouvelle version est déployée si elle est meilleure. | Haute |



\## 5. Exigences non fonctionnelles



| ID | Catégorie | Exigence | Critère mesurable |

|---|---|---|---|

| ENF-01 | Scalabilité | Le pipeline traite le jeu complet MovieLens 25M. | 25 millions de notes traitées par Spark sans erreur |

| ENF-02 | Scalabilité | Le système supporte plusieurs utilisateurs simultanés. | 50 requêtes simultanées sans échec |

| ENF-03 | Performance | Les recommandations s'affichent rapidement. | Temps de réponse < 2 s (objectif < 500 ms avec cache) |

| ENF-04 | Performance | L'entraînement du modèle reste raisonnable. | < 1 h sur le jeu complet avec GPU (Colab/Kaggle) |

| ENF-05 | Performance | L'approche hybride améliore le modèle de base. | NDCG@10 hybride > NDCG@10 non hybride |

| ENF-06 | Sécurité | Les mots de passe sont protégés. | Hachage bcrypt, jamais stockés en clair |

| ENF-07 | Sécurité | L'accès à l'API est contrôlé. | Authentification par jeton JWT, routes admin protégées |

| ENF-08 | Sécurité | Les secrets ne sont pas dans le code. | Variables d'environnement (.env non versionné) |

| ENF-09 | Sécurité | Les entrées utilisateur sont validées. | Validation côté serveur de tous les champs |

| ENF-10 | Maintenabilité | Le code est structuré et documenté. | Un dossier par module, README par module, docstrings/commentaires |

| ENF-11 | Maintenabilité | Le code est testé. | Tests unitaires pour l'ETL, l'API et le modèle, exécutés par la CI |

| ENF-12 | Fiabilité | Les erreurs ne bloquent pas la plateforme. | Si le service ML est indisponible, affichage des films populaires |

| ENF-13 | Fiabilité | Les recommandations sont cohérentes. | Aucun film déjà noté ni doublon dans une liste |

| ENF-14 | Explicabilité | Les explications sont claires et justes. | 100 % des recommandations ont une explication fondée sur des faits réels du graphe |

| ENF-15 | Utilisabilité | L'interface est simple et adaptée aux écrans. | Interface responsive (ordinateur et mobile) |

| ENF-16 | Portabilité | L'application s'installe facilement. | Lancement complet avec une seule commande : docker compose up |



\## 6. Contraintes



| ID | Contrainte |

|---|---|

| C-01 | Back-end Web en Node.js ; front-end en React (ou Vue.js / Angular). |

| C-02 | Traitement distribué avec Apache Spark. |

| C-03 | Deep Learning avec PyTorch ou TensorFlow/Keras. |

| C-04 | Ontologie conçue avec Protégé. |

| C-05 | Conteneurisation avec Docker et Docker Compose ; CI/CD avec GitHub Actions ou Jenkins ; suivi avec MLflow. |

| C-06 | Utilisation exclusive de données publiques. |

| C-07 | Un livrable est remis à la fin de chaque phase. |



\## 7. Hypothèses



\- Les notes de MovieLens représentent les préférences des utilisateurs.

\- L'entraînement des modèles peut se faire sur Google Colab ou Kaggle (GPU gratuit) si les machines de l'équipe ne suffisent pas.

\- Les affiches des films sont récupérées via les chemins fournis dans The Movies Dataset.



\## 8. Traçabilité



| Partie du cahier des charges | Exigences |

|---|---|

| III. Traitement Big Data | EF-01 à EF-08, ENF-01 |

| I. Gestion des connaissances | EF-09 à EF-14, EF-21 à EF-23 |

| II. Module Deep Learning | EF-15 à EF-20, ENF-05 |

| IV. Interface Web JavaScript | EF-24 à EF-35 |

| V. DevOps / MLOps | EF-36 à EF-41, ENF-16 |

| 5. Exigences non fonctionnelles | ENF-01 à ENF-16 |

