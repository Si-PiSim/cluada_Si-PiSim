/*Q1: Liste des employé.e.s avec le nom de leur service triée par service puis par nom */
SELECT 
employe.nom,
employe.prenom,
service.nom
FROM employe
JOIN service
  ON employe.service_id = service.id
ORDER BY  service.nom, employe.nom;

/*Q2: Le nombre d'employé·e·s par service.*/
SELECT
    service.nom,
    COUNT(employe.id) AS nombre_employes
FROM service
LEFT JOIN employe
    ON employe.service_id = service.id
GROUP BY service.id, service.nom
ORDER BY service.nom;

/*Q3: le CA total de la machine à café sur la période, en euros.*/
SELECT
    SUM(prix_centimes) / 100.0 AS chiffre_affaires_euros
FROM transaction_cafe;

/*Q4: Le nombre de cafés tirés par boisson - quelle est la boisson la plus populaire chez Adakor*/
SELECT boisson,
COUNT (*) AS nombre_tirages
FROM transaction_cafe
GROUP BY boisson
ORDER BY nombre_tirages DESC;

/*Q5: Le montant dépensé en café par personne (nom, prénom, total en euros), du plus dépensier au moins dépensier.*/
SELECT
    employe.nom,
    employe.prenom,
    SUM(transaction_cafe.prix_centimes) / 100.0 AS montant_depense_euros
FROM employe
JOIN transaction_cafe
    ON employe.id = transaction_cafe.employe_id
GROUP BY
    employe.id,
    employe.nom,
    employe.prenom
ORDER BY montant_depense_euros DESC;