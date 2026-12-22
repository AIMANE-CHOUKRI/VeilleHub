-- DROP DATABASE IF EXISTS veillehub;

-- CREATE DATABASE IF NOT EXISTS veillehub;

-- USE veillehub;

-- CREATE TABLE formateurs {
--     id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
--     nom VARCHAR(20) NOT NULL,
--     prenom VARCHAR(20) NOT NULL,
--     email VARCHAR(100) UNIQUE NOT NULL
-- };

-- CREATE TABLE sujets {
--     id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
--     titre VARCHAR(150) NOT NULL,
--     categorie ENUM("front","back","bdd","outils","soft_skills"),
--     difficulte ENUM(1,2,3),
--     description text,
--     date_creation DATE DEFAULT(CURRENT_DATE),
--     Foreign Key (formateur_id) REFERENCES (formateurs.id) NOT NULL
-- }

-- CREATE TABLE apprenants {
--     id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
--     nom VARCHAR(20) NOT NULL,
--     prenom VARCHAR(20) NOT NULL,
--     email VARCHAR(100) UNIQUE NOT NULL,
--     classe VARCHAR(20) DEFAULT('A1')
-- }

-- CREATE TABLE presentations {
--     id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
--     Foreign Key (apprenant_id) REFERENCES (apprenants.id) NOT NULL,
--     Foreign Key (sujet_id) REFERENCES (sujets.id) NOT NULL,
--     date_presentation date NOT NULL,
--     note DECIMAL(2,2) CHECK(note BETWEEN 0 AND 20),
--     feedback text
-- }

DROP DATABASE IF EXISTS veillehub;
CREATE DATABASE IF NOT EXISTS veillehub;
USE veillehub;

CREATE TABLE formateurs (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nom VARCHAR(20) NOT NULL,
    prenom VARCHAR(20) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE sujets (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    titre VARCHAR(150) NOT NULL,
    categorie ENUM('front', 'back', 'bdd', 'outils', 'soft_skills'),
    difficulte TINYINT CHECK (difficulte BETWEEN 1 AND 3),
    description TEXT,
    date_creation DATE DEFAULT (CURRENT_DATE),
    formateur_id INT NOT NULL,
    FOREIGN KEY (formateur_id) REFERENCES formateurs(id)
);

CREATE TABLE apprenants (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nom VARCHAR(20) NOT NULL,
    prenom VARCHAR(20) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    classe VARCHAR(20) DEFAULT 'A1'
);

CREATE TABLE presentations (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    apprenant_id INT NOT NULL,
    sujet_id INT NOT NULL,
    date_presentation DATE NOT NULL,
    note DECIMAL(4, 2) NULL CHECK (note BETWEEN 0 AND 20),
    feedback TEXT,
    UNIQUE (apprenant_id, sujet_id),
    FOREIGN KEY (apprenant_id) REFERENCES apprenants(id) ON DELETE CASCADE,
    FOREIGN KEY (sujet_id) REFERENCES sujets(id) ON DELETE RESTRICT
);
