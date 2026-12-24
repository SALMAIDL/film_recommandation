\# Sources de données



\## 1. MovieLens (GroupLens Research, University of Minnesota)



\- Lien : https://grouplens.org/datasets/movielens/

\- Versions utilisées :

&#x20; - \*\*latest-small\*\* (développement) : 100 836 notes, 610 utilisateurs, 9 742 films

&#x20; - \*\*25M\*\* (passage à l'échelle) : 25 millions de notes, 162 000 utilisateurs, 62 000 films

\- Licence : usage de recherche, non commercial, citation obligatoire

&#x20; (F. Maxwell Harper and Joseph A. Konstan. 2015. The MovieLens Datasets: History and Context. ACM TiiS 5, 4).

\- Format : CSV, séparateur virgule, encodage UTF-8



| Fichier | Colonnes | Description |

|---|---|---|

| ratings.csv | userId, movieId, rating, timestamp | Note de 0,5 à 5 (pas de 0,5), date en secondes depuis 1970 |

| movies.csv | movieId, title, genres | Titre avec année entre parenthèses, genres séparés par une barre verticale |

| tags.csv | userId, movieId, tag, timestamp | Mot ou expression libre ajouté par un utilisateur |

| links.csv | movieId, imdbId, tmdbId | Identifiants IMDb et TMDB du film |



\## 2. The Movies Dataset (Kaggle, Rounak Banik)



\- Lien : https://www.kaggle.com/datasets/rounakbanik/the-movies-dataset

\- Contenu : métadonnées des 45 000 films du MovieLens complet (sortis avant juillet 2017), issues de l'API TMDB

\- Licence : voir la page Kaggle

\- Format : CSV ; certaines colonnes contiennent des listes au format JSON (style Python)



| Fichier | Colonnes principales | Description |

|---|---|---|

| movies\_metadata.csv | id, title, overview, genres, release\_date, runtime, budget, revenue, original\_language, poster\_path, vote\_average, vote\_count | Fiche du film ; id = identifiant TMDB |

| credits.csv | cast, crew, id | Acteurs (avec ordre d'apparition) et équipe technique (avec le poste, dont « Director ») |

| keywords.csv | id, keywords | Mots-clés de l'intrigue |



Fichiers non utilisés : ratings.csv, ratings\_small.csv (doublons de MovieLens).



\## 3. Jointure entre les sources



```

MovieLens.links.tmdbId  =  Kaggle.movies\_metadata.id  =  Kaggle.credits.id  =  Kaggle.keywords.id

MovieLens.links.movieId =  MovieLens.ratings.movieId  =  MovieLens.movies.movieId

```



\## 4. Problèmes connus à traiter (Partie 7)



\- movies\_metadata.id contient quelques valeurs non numériques (lignes corrompues) : à filtrer.

\- Certains films MovieLens n'ont pas de tmdbId : à conserver sans métadonnées enrichies, ou à exclure.

\- cast, crew, keywords et genres (Kaggle) sont des chaînes JSON : à convertir.

\- budget et revenue valent souvent 0 : à traiter comme valeurs manquantes.

\- L'année doit être extraite du titre MovieLens (ex. « Toy Story (1995) »).



\## 5. Récupération des données



Les données ne sont pas versionnées sur GitHub. Pour les récupérer : lancer `data\\download\_data.bat` depuis la racine du projet.

