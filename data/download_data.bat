@echo off
REM ============================================================
REM  Telechargement des donnees du projet film_recommandation
REM  A lancer depuis la racine du projet : data\download_data.bat
REM ============================================================

echo [1/3] Creation des dossiers...
if not exist data\raw\movielens mkdir data\raw\movielens
if not exist data\raw\tmdb mkdir data\raw\tmdb

echo [2/3] Telechargement de MovieLens latest-small...
curl -L -o data\raw\ml-latest-small.zip https://files.grouplens.org/datasets/movielens/ml-latest-small.zip
if not exist data\raw\ml-latest-small.zip echo ECHEC du telechargement : ouvrir https://files.grouplens.org/datasets/movielens/ml-latest-small.zip dans le navigateur et placer le fichier dans data\raw\
if exist data\raw\ml-latest-small.zip tar -xf data\raw\ml-latest-small.zip -C data\raw\movielens
if exist data\raw\ml-latest-small.zip del data\raw\ml-latest-small.zip

echo [3/3] The Movies Dataset (Kaggle) : telechargement manuel
echo   1. Ouvrir https://www.kaggle.com/datasets/rounakbanik/the-movies-dataset
echo   2. Cliquer sur Download et placer archive.zip dans data\raw\
echo   3. Lancer :  tar -xf data\raw\archive.zip -C data\raw\tmdb
echo   4. Puis    :  del data\raw\archive.zip data\raw\tmdb\ratings.csv

echo Termine.
pause