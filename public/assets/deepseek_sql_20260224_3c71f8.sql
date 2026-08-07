-- Création de la base de données
CREATE DATABASE IF NOT EXISTS plateforme_educative;
USE plateforme_educative;

-- Table des directeurs (pré-remplie)
CREATE TABLE directeurs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    mot_de_passe VARCHAR(255) NOT NULL,
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insertion du directeur par défaut
INSERT INTO directeurs (nom, prenom, email, mot_de_passe) 
VALUES ('Admin', 'Super', 'directeur@ecole.com', '$2y$10$YourHashedPasswordHere');

-- Table des professeurs
CREATE TABLE professeurs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    mot_de_passe VARCHAR(255) NOT NULL,
    specialite VARCHAR(100),
    directeur_id INT,
    date_inscription TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (directeur_id) REFERENCES directeurs(id)
);

-- Table des étudiants
CREATE TABLE etudiants (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    mot_de_passe VARCHAR(255) NOT NULL,
    professeur_id INT,
    directeur_id INT,
    date_inscription TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (professeur_id) REFERENCES professeurs(id),
    FOREIGN KEY (directeur_id) REFERENCES directeurs(id)
);

-- Table des cours
CREATE TABLE cours (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom_cours VARCHAR(100) NOT NULL,
    professeur_id INT,
    FOREIGN KEY (professeur_id) REFERENCES professeurs(id)
);

-- Table des notes et assiduité
CREATE TABLE notes_assiduite (
    id INT PRIMARY KEY AUTO_INCREMENT,
    etudiant_id INT,
    cours_id INT,
    type_evaluation ENUM('controle', 'examen') NOT NULL,
    note DECIMAL(4,2),
    assidu BOOLEAN DEFAULT FALSE,
    date_evaluation DATE NOT NULL,
    FOREIGN KEY (etudiant_id) REFERENCES etudiants(id),
    FOREIGN KEY (cours_id) REFERENCES cours(id)
);