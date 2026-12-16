CREATE DATABASE IF NOT EXISTS kari;

USE kari;

CREATE TABLE
    clients (
        id INT PRIMARY KEY AUTO_INCREMENT,
        nom VARCHAR(100) NOT NULL,
        prenom VARCHAR(100) NOT NULL,
        telephone CHAR(10) NOT NULL UNIQUE,
        email VARCHAR(150),
        ville VARCHAR(100),
        date_permis DATE,
        source VARCHAR(100),
        remarque TEXT,
        CHECK (telephone REGEXP '^06[0-9]{8}$')
    );

CREATE TABLE
    vehicules (
        id INT PRIMARY KEY AUTO_INCREMENT,
        immatriculation VARCHAR(20) UNIQUE NOT NULL,
        marque VARCHAR(100) NOT NULL,
        modele VARCHAR(100) NOT NULL,
        annee YEAR NOT NULL,
        carburant VARCHAR(30),
        couleur VARCHAR(50),
        prix_jour_centimes INT NOT NULL,
        kilometrage INT,
        CHECK (
            REGEXP_LIKE (immatriculation, '^[0-9]{5}-[A-Z]-[0-9]$', 'c')
        ),
        CHECK (prix_jour_centimes BETWEEN 20000 AND 80000),
        CHECK (kilometrage >= 0)
    );

CREATE TABLE
    reservations (
        id INT PRIMARY KEY AUTO_INCREMENT,
        client_id INT NOT NULL,
        vehicule_id INT NOT NULL,
        date_debut DATE NOT NULL,
        date_fin DATE NOT NULL,
        prix_jour_centimes INT NOT NULL,
        caution_centimes INT NOT NULL,
        statut VARCHAR(20) NOT NULL DEFAULT 'en_attente',
        note TEXT,
        FOREIGN KEY (client_id) REFERENCES clients (id) ON DELETE RESTRICT,
        FOREIGN KEY (vehicule_id) REFERENCES vehicules (id) ON DELETE RESTRICT,
        UNIQUE (client_id, date_debut),
        CHECK (date_fin > date_debut),
        CHECK (prix_jour_centimes BETWEEN 20000 AND 80000),
        CHECK (caution_centimes BETWEEN 0 AND 500000),
        CHECK (
            statut IN (
                'en_attente',
                'confirmee',
                'en_cours',
                'terminee',
                'annulee'
            )
        )
    );

CREATE TABLE
    paiements (
        id INT PRIMARY KEY AUTO_INCREMENT,
        reservation_id INT NOT NULL,
        date_paiement DATE NOT NULL,
        montant_centimes INT NOT NULL,
        mode VARCHAR(100) NOT NULL,
        FOREIGN KEY (reservation_id) REFERENCES reservations (id) ON DELETE CASCADE,
        CHECK (montant_centimes > 0),
        CHECK (mode IN ('especes', 'carte', 'virement'))
    );

CREATE TABLE
    entretiens (
        id INT PRIMARY KEY AUTO_INCREMENT,
        vehicule_id INT NOT NULL,
        type VARCHAR(100) NOT NULL,
        date_prevue DATE NOT NULL,
        date_realisee DATE,
        cout_centimes INT NOT NULL,
        detail VARCHAR(150),
        FOREIGN KEY (vehicule_id) REFERENCES vehicules (id) ON DELETE RESTRICT,
        CHECK (cout_centimes >= 0)
    );
    