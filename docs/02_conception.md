\# Conception générale



\## 1. Diagramme de cas d'utilisation



!\[Cas d'utilisation](images/cas\_utilisation.png)



Acteurs : Visiteur, Utilisateur, Administrateur, Système de réentraînement.



\## 2. Fiches des cas d'utilisation principaux



(coller ici les fiches UC8 et UC7 de la partie 3.2)



\## 3. Architecture générale



(coller ici le bloc ```mermaid de la partie 3.3)



\### Choix techniques



| Composant | Technologie | Justification |

|---|---|---|

| Traitement des données | Apache Spark (PySpark) | Traitement distribué de 25 millions de notes |

| Stockage applicatif | MongoDB | Documents JSON, intégration simple avec Node.js |

| Stockage analytique | Parquet | Format colonne compressé, lu rapidement par Spark et Python |

| Ontologie | OWL / Protégé | Imposé par le cahier des charges, standard du Web sémantique |

| Graphe de connaissances | Neo4j | Requêtes sur les relations et les chemins pour les explications |

| Deep Learning | PyTorch | Flexible pour construire NCF et la fusion hybride |

| Service ML | FastAPI | API Python rapide, documentation automatique |

| Back-end | Node.js / Express | Imposé par le cahier des charges |

| Front-end | React | Composants réutilisables, large communauté |

| Conteneurs | Docker / Docker Compose | Lancement de tout le système en une commande |

| CI/CD | GitHub Actions | Intégré à GitHub, gratuit |

| Suivi ML | MLflow | Suivi des expériences et versions des modèles |

| Surveillance | Prometheus + Grafana | Métriques et tableaux de bord |

