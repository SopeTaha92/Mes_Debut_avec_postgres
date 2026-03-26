

-- Série D'Exercice 1:

🟢 Niveau 1 – Types de données et contraintes

Exo 1.1

"""
Crée une table produits avec :

Un identifiant auto-incrémenté (clé primaire)

Un nom (obligatoire, max 100 caractères)

Un prix (obligatoire, positif, avec 2 décimales)

Un code barre (unique, obligatoire)
"""

CREATE TABLE produits(
    id_produit SERIAL PRIMARY KEY,
    nom NOT NULL CHECK(LENGTH(nom) <= 100),-- LENGTH (pas LENGHT) via la correction
    prix NUMERIC(10, 2) NOT NULL CHECK(prix > 0),-- > 0 (pas >=0) pour éviter gratuit via la correction
    code_bare TEXT NOT NULL UNIQUE--type TEXT via la correction
)
--pour le code_bare je sais s'il faut mettre TEXT IMAGE ou autre raison pour laquelle je l'ai laissé comme ça 

Exo 1.2

--Pour le prix négatif : postgres me renvoie une erreur suite à une violation sur la colonne prix car le prix ne peux pas etre négatif ni égal à 0
--Pour le code_bare déjà utilisé :  c'est la meme chose vioation car elles doivent etre unique 
--Pour le nom NULL :  aussi pareil le nom ne peux etre null est > 100 caractéres

🟡 Niveau 2 – Jointures

Exercice 2.1 

SELECT cl.nom, count(c.produit) as total_produit, COALESCE(SUM(c.prix_total), 0) as montant_total
from clients cl
LEFT JOIN commandes c ON cl.client_id = c.id_client 
GROUP BY cl.nom
ORDER BY montant_total DESC;
--J'y est meme ajouté l'ORDER BY DESC à la fin 





Exercice 2.2
--Ajoute un nouveau client "Awa" de "Mbour" qui n'a pas encore commandé. Vérifie qu'il apparaît bien dans ta requête précédente avec 0.
INSERT INTO clients (nom, ville)
VALUES('Awa', 'Mbour');
--Aide j'avais du mal à inserer vu que j'avais mis "Awa" de cette et il me dis que la colonne awa n'existe pas dis le mettre comme suit pour qu'il marche 'Awa'

--Tu as compris l'erreur de syntaxe : les chaînes de caractères doivent être entre guillemets simples 'Awa', pas entre guillemets doubles. via la correction

--Vérifie qu'il apparaît bien dans ta requête précédente avec 0.
SELECT cl.nom, count(c.produit) as total_produit, COALESCE(SUM(c.prix_total), 0) as montant_total
from clients cl
LEFT JOIN commandes c ON cl.client_id = c.id_client 
GROUP BY cl.nom
ORDER BY montant_total DESC;
--Après vérification c'est correcte 


Exercice 2.3
--Écris une requête qui affiche toutes les commandes avec le nom du client. Si un client a été supprimé (théoriquement), affiche "Client inconnu".

SELECT c.produit, COALESCE(cl.nom , 'Client inconnu')
FROM commandes c
FULL JOIN clients cl ON c.id_client = cl.client_id
GROUP BY c.produit, cl.nom

"""
Problème : Tu n'as pas besoin de GROUP BY ici. Et FULL JOIN est trop large (tu n'as pas besoin des clients sans commandes).

Version corrigée :

sql
SELECT c.produit, COALESCE(cl.nom, 'Client inconnu') as client_nom
FROM commandes c
LEFT JOIN clients cl ON c.id_client = cl.client_id;
Pourquoi : On veut toutes les commandes, et si le client a été supprimé, on affiche 'Client inconnu'. LEFT JOIN suffit.
"""

🟠 Niveau 3 – Agrégations et GROUP BY

Exercice 3.1
Ajoute 3 nouvelles commandes pour Fatou :

"Téléphone", 120000

"Casque", 35000

"Sac", 45000



INSERT INTO commandes (produit, prix_total, id_client)
VALUES
    ('Téléphone', 120000 , 3),

    ('Casque', 35000 , 3),

    ('Sac', 45000 , 3);
-- là tu m'a bien aidé avec cette exo j'ai un peu galéré à inserer les données mais alhamdoulillah j'y suis parvenue et les erreurs m'ont bien aidé

Exercice 3.2
Écris une requête qui affiche pour chaque client :

Son nom

Le nombre de commandes

Le montant moyen de ses commandes (arrondi à 2 décimales)

Le montant total dépensé

SELECT cl.nom, count(commande_id) as nbr_commandes, ROUND(AVG(c.prix_total), 2) as commande_moyen, SUM(c.prix_total) as total_depense
FROM clients cl
JOIN commandes c ON cl.client_id = c.id_client
GROUP BY cl.nom

"""
Problème : INNER JOIN exclut les clients sans commandes. Donc Fatou (qui a des commandes) apparaît, mais Awa (sans commande) n'apparaît pas.

Version corrigée (si tu veux aussi les clients sans commandes) :

sql
SELECT cl.nom, 
       COUNT(c.commande_id) as nbr_commandes,
       COALESCE(ROUND(AVG(c.prix_total), 2), 0) as commande_moyen,
       COALESCE(SUM(c.prix_total), 0) as total_depense
FROM clients cl
LEFT JOIN commandes c ON cl.client_id = c.id_client
GROUP BY cl.nom;
"""

Exercice 3.3
Écris une requête qui affiche les villes qui ont plus de 1 client, avec :

Le nom de la ville

Le nombre de clients

--L'âge moyen des clients (on n'a pas encore ajouté l'âge, tu peux passer ou ajouter la colonne)

SELECT ville, COUNT(client_id) as nbr_clients, ROUND(AVG(age), 2) as age_moyen
from clients
GROUP BY ville
HAVING COUNT(client_id) > 1 ;
-- Pour l'age j'ai pas ajouter la colonne mais le code pour effectuer cette requete 

🔴 Niveau 4 – Cas pratiques (mélange des concepts)

Exercice 4.1

Ajoute une colonne age à la table clients (type approprié). Ajoute des âges pour chaque client.

ALTER TABLE clients ADD COLUMN age SMALLINT;--Je le savais pas j'ai du faire un peu de recherche pour savoir comment on utilise ALTER TABLE je savais qu'il fallait passer par là mais pas comment 

SELECT * from clients--Pour vérifier que la colonne est bien là

UPDATE clients SET age = 24 WHERE client_id = 1;
UPDATE clients SET age = 22 WHERE client_id = 2;
UPDATE clients SET age = 23 WHERE client_id = 3;
UPDATE clients SET age = 30 WHERE client_id = 4;
--Pour la mise à jour ici aussi c'est pareil que pour l'ajout de la nouvelle colonne je connaissais UPDATE mais pas comment l'utilisé j'ai du aussi faire des recherches

Exercice 4.2

Écris une requête qui affiche pour chaque ville :

Le nombre de clients

--L'âge minimum

L'âge maximum

L'âge moyen

--Le nombre total de produits commandés par les clients de cette ville

SELECT cl.ville, COUNT(cl.client_id) as nbr_clients, MIN(cl.age) as age_min, MAX(cl.age) as age_max, ROUND(AVG(cl.age), 2) as age_moyen, COUNT(c.produit) as total_produits
from clients cl
JOIN commandes c ON cl.client_id = c.id_client
GROUP BY ville
HAVING COUNT(client_id) > 1 ;

"""
Problèmes :

INNER JOIN exclut les clients sans commandes (donc les produits ne seront pas comptés pour eux)

HAVING COUNT(client_id) > 1 est redondant ici

Version corrigée (si tu veux toutes les villes, même celles sans commandes) :

sql
SELECT cl.ville, 
       COUNT(DISTINCT cl.client_id) as nbr_clients,
       MIN(cl.age) as age_min,
       MAX(cl.age) as age_max,
       ROUND(AVG(cl.age), 2) as age_moyen,
       COUNT(c.produit) as total_produits
FROM clients cl
LEFT JOIN commandes c ON cl.client_id = c.id_client
GROUP BY cl.ville;
"""

Exercice 4.3

Écris une requête qui identifie les clients "VIP" :

"Platine" : plus de 3 commandes OU plus de 500 000 FCFA dépensés

"Or" : 2-3 commandes OU 200 000 - 500 000 FCFA

"Standard" : moins de 2 commandes ET moins de 200 000 FCFA

Affiche nom, ville, nombre de commandes, total dépensé, et statut VIP.

SELECT cl.nom, cl.ville, COUNT(c.produit) as nbr_commandes, SUM(c.prix_total) as total_depense,
    CASE 
        WHEN COUNT(c.produit) > 3 OR SUM(c.prix_total) > 500000 THEN 'Platine'
        WHEN COUNT(c.produit) BETWEEN 2 AND 3 OR SUM(c.prix_total) BETWEEN 200000 AND 500000 THEN 'Or'
        ELSE 'Standard'
    END as statut
FROM clients cl 
JOIN commandes c ON cl.client_id = c.id_client
GROUP BY cl.nom, cl.ville;
--J'avais commis une petite erreur en écrivant les montant avec des espaces comme suit : 500 000

