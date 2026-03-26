
# 🚀 Maîtrise de PostgreSQL : De la Gestion à l'Analyse Relationnelle

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![Status](https://img.shields.io/badge/Status-En_Cours-green?style=for-the-badge)

## 📋 Présentation du Projet
Ce dépôt documente mon apprentissage intensif de **PostgreSQL**. L'objectif est de démontrer ma capacité à structurer des bases de données relationnelles complexes et à extraire des indicateurs décisionnels (Insights) pour le business.

## 🛠️ Compétences Techniques Démontrées

### 1. Architecture des Données (DDL)
* **Contraintes d'intégrité** : Mise en place de `PRIMARY KEY`, `FOREIGN KEY` et `CONSTRAINT` nommées pour garantir la fiabilité des données.
* **Évolution de Schéma** : Utilisation de `ALTER TABLE` pour faire évoluer les structures existantes sans perte d'information.

### 2. Analyse Avancée (DQL)
* **Logique Conditionnelle** : Segmentation fine via des `CASE WHEN` imbriqués (ex: Priorisation des clients par région et âge).
* **Agrégations Complexes** : Maîtrise des fonctions `SUM`, `AVG`, `COUNT` combinées avec `GROUP BY` et `HAVING`.
* **Relations Table-à-Table** : Utilisation des jointures `INNER JOIN` et `LEFT JOIN` pour croiser les données clients et commandes.

## 📊 Exemple d'Analyse : Score de Priorité Géo-Démographique
Dans ce projet, j'ai mis en place une logique de scoring automatique pour identifier les zones d'intervention prioritaires au Sénégal :

```sql
SELECT nom, prenom, age, adresse,
    CASE 
        WHEN adresse = 'Dakar' AND age > 40 THEN 'URGENT'
        WHEN adresse = 'Dakar' AND age <= 40 THEN 'MOYEN'
        WHEN adresse = 'Saint-Louis' THEN 'ZONE_NORD'
        ELSE 'BASSE'
    END as Priorite
FROM clients
ORDER BY Priorite ASC;

🏗️ Structure du Dépôt
test1.session.sql : Script complet contenant la création des tables, l'insertion des données de test et les requêtes d'analyse.

📈 Prochaines Étapes
[ ] Intégration de sous-requêtes complexes.

[ ] Automatisation des rapports SQL via des scripts Python (Pandas).

[ ] Optimisation des performances avec les Index.
