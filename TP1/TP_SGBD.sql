CREATE TABLE utilisateurs (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE produits (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(150) NOT NULL,
    prix NUMERIC(10,2) NOT NULL,
    stock INT NOT NULL,
    description TEXT,
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE commandes (
    id SERIAL PRIMARY KEY,
    utilisateur_id INT NOT NULL,
    date_commande TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    statut VARCHAR(50) NOT NULL,
    FOREIGN KEY (utilisateur_id) REFERENCES utilisateurs(id)
        ON DELETE CASCADE
);

CREATE TABLE lignes_commandes (
    id SERIAL PRIMARY KEY,
    commande_id INT NOT NULL,
    produit_id INT NOT NULL,
    quantite INT NOT NULL,
    prix_unitaire NUMERIC(10,2) NOT NULL,
    FOREIGN KEY (commande_id) REFERENCES commandes(id)
        ON DELETE CASCADE,
    FOREIGN KEY (produit_id) REFERENCES produits(id)
);

CREATE TABLE avis (
    id SERIAL PRIMARY KEY,
    utilisateur_id INT NOT NULL,
    produit_id INT NOT NULL,
    note INT CHECK (note BETWEEN 1 AND 5),
    commentaire TEXT,
    date_avis TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (utilisateur_id) REFERENCES utilisateurs(id)
        ON DELETE CASCADE,
    FOREIGN KEY (produit_id) REFERENCES produits(id)
        ON DELETE CASCADE,
    UNIQUE (utilisateur_id, produit_id)
);

CREATE TABLE journaux_activite (
    id SERIAL PRIMARY KEY,
    utilisateur_id INT,
    action VARCHAR(255) NOT NULL,
    horodatage TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (utilisateur_id) REFERENCES utilisateurs(id)
        ON DELETE SET NULL
);




INSERT INTO utilisateurs (nom, email, mot_de_passe)
VALUES
('Ali Ben', 'ali@mail.com', 'hash1'),
('Sara Amine', 'sara@mail.com', 'hash2'),
('michele' , 'michele@gmail.com', 'hash3');

-- Produits
INSERT INTO produits (nom, prix, stock, description)
VALUES
('PC Portable', 850.00, 10, 'Ordinateur 16Go RAM'),
('Souris', 15.50, 50, 'Souris sans fil'),
('clavier' , 30 , 70 , 'clavier_robuste');

-- Commande
INSERT INTO commandes (utilisateur_id, statut)
VALUES 
(1, 'en_cours'),
(2, 'valider');


-- Lignes de commande
INSERT INTO lignes_commandes (commande_id, produit_id, quantite, prix_unitaire)
VALUES
(1, 1, 1, 850.00);


-- Avis
INSERT INTO avis (utilisateur_id, produit_id, note, commentaire)
VALUES (2, 1, 5, 'Excellent produit');

-- Journal d’activité
INSERT INTO journaux_activite (utilisateur_id, action)
VALUES (1, 'Création de commande');

SELECT * FROM commandes;


SELECT * FROM utilisateurs;

SELECT id, utilisateur_id, statut
FROM commandes;



SELECT nom, prix, stock
FROM produits
WHERE stock > 0;


SELECT c.id, u.nom, c.date_commande, c.statut
FROM commandes c
JOIN utilisateurs u ON c.utilisateur_id = u.id;


SELECT p.nom, lc.quantite, lc.prix_unitaire
FROM lignes_commandes lc
JOIN produits p ON lc.produit_id = p.id
WHERE lc.commande_id = 1;



SELECT u.nom, p.nom AS produit, a.note, a.commentaire
FROM avis a
JOIN utilisateurs u ON a.utilisateur_id = u.id
JOIN produits p ON a.produit_id = p.id;


SELECT c.id AS commande_id,
       u.nom AS client,
       p.nom AS produit,
       lc.quantite,
       lc.prix_unitaire
FROM lignes_commandes lc
JOIN commandes c ON lc.commande_id = c.id
JOIN utilisateurs u ON c.utilisateur_id = u.id
JOIN produits p ON lc.produit_id = p.id;



SELECT p.nom, a.note, a.commentaire
FROM produits p
LEFT JOIN avis a ON p.id = a.produit_id;


BEGIN;

-- 1. Créer la commande
INSERT INTO commandes (utilisateur_id, statut)
VALUES (1, 'en_cours')
RETURNING id;



