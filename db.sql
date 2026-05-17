-- =====================================
-- TABLE VILLE
-- =====================================
CREATE TABLE ville (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL
);

-- =====================================
-- TABLE DEPOT
-- =====================================
CREATE TABLE depot (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    adresse VARCHAR(255),
    telephone VARCHAR(20),
    ville_id INT,
    FOREIGN KEY (ville_id) REFERENCES ville(id)
);

-- =====================================
-- TABLE SERVICE
-- =====================================
CREATE TABLE service (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    responsable VARCHAR(100)
);

-- =====================================
-- TABLE SPECIALITE
-- =====================================
CREATE TABLE specialite (
    id INT PRIMARY KEY AUTO_INCREMENT,
    libelle VARCHAR(100) NOT NULL,
    description TEXT
);

-- =====================================
-- TABLE PERSONNE
-- =====================================
CREATE TABLE personne (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    telephone VARCHAR(20),
    password VARCHAR(255) NOT NULL,
    type_personne ENUM('DSI', 'EMPLOYE', 'TS') NOT NULL,
    depot_id INT,
    service_id INT,
    specialite_id INT,
    FOREIGN KEY (depot_id) REFERENCES depot(id),
    FOREIGN KEY (service_id) REFERENCES service(id),
    FOREIGN KEY (specialite_id) REFERENCES specialite(id)
);

-- =====================================
-- TABLE CATEGORIE
-- =====================================
CREATE TABLE categorie (
    id INT PRIMARY KEY AUTO_INCREMENT,
    libelle VARCHAR(100) NOT NULL
);

-- =====================================
-- TABLE RECLAMATION
-- =====================================
CREATE TABLE reclamation (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titre VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    dateCreation DATE,
    dateCloture DATE,
    priorite ENUM('FAIBLE', 'MOYENNE', 'HAUTE', 'CRITIQUE') DEFAULT 'MOYENNE',
    statut ENUM('EN_ATTENTE', 'EN_COURS', 'RESOLU', 'FERME') DEFAULT 'EN_ATTENTE',
    employe_id INT NOT NULL,
    dsi_id INT,
    ts_id INT,
    categorie_id INT,
    FOREIGN KEY (employe_id) REFERENCES personne(id),
    FOREIGN KEY (dsi_id) REFERENCES personne(id),
    FOREIGN KEY (ts_id) REFERENCES personne(id),
    FOREIGN KEY (categorie_id) REFERENCES categorie(id)
);

-- =====================================
-- TABLE COMMENTAIRE
-- =====================================
CREATE TABLE commentaire (
    id INT PRIMARY KEY AUTO_INCREMENT,
    contenu TEXT NOT NULL,
    dateCommentaire TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reclamation_id INT NOT NULL,
    personne_id INT NOT NULL,
    FOREIGN KEY (reclamation_id) REFERENCES reclamation(id),
    FOREIGN KEY (personne_id) REFERENCES personne(id)
);

-- =====================
-- VILLES
-- =====================
INSERT INTO ville(nom) VALUES ('Casablanca'), ('Rabat'), ('Tanger');

-- =====================
-- DEPOTS
-- =====================
INSERT INTO depot (nom, adresse, telephone, ville_id) VALUES 
('Depot Casa', 'Hay Mohmadi', '0522000000', 1),
('Depot Rabat', 'Agdal', '0537000000', 2);

-- =====================
-- SERVICES
-- =====================
INSERT INTO service (nom, responsable) VALUES 
('Informatique', 'Mr Ahmed'),
('Finance', 'Mme Sara');

-- =====================
-- SPECIALITES
-- =====================
INSERT INTO specialite (libelle, description) VALUES 
('Reseau', 'Problemes reseau'),
('Hardware', 'Maintenance PC'),
('Software', 'Problemes logiciels');

-- =====================
-- PERSONNES
-- =====================
INSERT INTO personne (nom, prenom, email, telephone, password, type_personne) VALUES 
('Admin', 'SI', 'admin@societe.ma', '0600000000', '1234', 'DSI');

INSERT INTO personne (nom, prenom, email, telephone, password, type_personne, depot_id, service_id) VALUES 
('Ali', 'Ben', 'ali@societe.ma', '0611111111', '1234', 'EMPLOYE', 1, 1),
('Sara', 'Karim', 'sara@societe.ma', '0622222222', '1234', 'EMPLOYE', 2, 2);

INSERT INTO personne (nom, prenom, email, telephone, password, type_personne, specialite_id) VALUES 
('Yassine', 'Tech', 'yassine@societe.ma', '0633333333', '1234', 'TS', 1),
('Hamza', 'PC', 'hamza@societe.ma', '0644444444', '1234', 'TS', 2);

-- =====================
-- CATEGORIES
-- =====================
INSERT INTO categorie(libelle) VALUES ('Materiel'), ('Logiciel'), ('Reseau');

-- =====================
-- RECLAMATIONS
-- =====================
INSERT INTO reclamation (titre, description, dateCreation, priorite, employe_id, dsi_id, ts_id, categorie_id) VALUES 
('Probleme imprimante', 'Imprimante ne fonctionne pas', CURDATE(), 'HAUTE', 2, 1, 4, 1);

-- =====================
-- COMMENTAIRES
-- =====================
INSERT INTO commentaire (contenu, reclamation_id, personne_id) VALUES ('Incident pris en charge', 1, 4);
