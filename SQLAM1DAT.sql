CREATE DATABASE SQLAM1DAT;
GO

USE SQLAM1DAT;
GO
CREATE TABLE Clients (
    id_client INT IDENTITY PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    date_naissance DATE,
    ville VARCHAR(50),
    portable VARCHAR(20),
    fixe VARCHAR(20)
);

CREATE TABLE Categories (
    id_categorie INT IDENTITY PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL,
    id_cat_parent INT NULL,

    CONSTRAINT FK_Categories_Parent
        FOREIGN KEY (id_cat_parent)
        REFERENCES Categories(id_categorie)
);
CREATE TABLE Articles (
    id_article INT IDENTITY PRIMARY KEY,
    designation VARCHAR(100) NOT NULL,
    prix_ht DECIMAL(10,2) NOT NULL,
    prix_ttc DECIMAL(10,2) NOT NULL,
    description VARCHAR(255),
    id_categorie INT NOT NULL,
    CONSTRAINT FK_Articles_Categories
        FOREIGN KEY (id_categorie)
        REFERENCES Categories(id_categorie)
);

CREATE TABLE Commandes (
    id_commande INT IDENTITY PRIMARY KEY,
    date_cmd DATE NOT NULL,
    statut VARCHAR(20) NOT NULL,
    id_client INT NOT NULL,
    CONSTRAINT FK_Commandes_Clients
        FOREIGN KEY (id_client)
        REFERENCES Clients(id_client)
);
CREATE TABLE Details_commandes (
    id_commande INT NOT NULL,
    numero_ligne INT NOT NULL,
    id_article INT NOT NULL,
    quantite INT NOT NULL,
    CONSTRAINT PK_Details_commandes
        PRIMARY KEY (id_commande, numero_ligne),
    CONSTRAINT FK_Details_Commandes
        FOREIGN KEY (id_commande)
        REFERENCES Commandes(id_commande),
    CONSTRAINT FK_Details_Articles
        FOREIGN KEY (id_article)
        REFERENCES Articles(id_article)
);

-- Insertion des catégories
INSERT INTO Categories(libelle, id_cat_parent) VALUES
('Informatique', NULL),
('Téléphones', NULL),
('TV', NULL),
('PC Portable', 1),
('PC Fixe', 1),
('Accessoires', 1),
('Smartphones', 2),
('Tablettes', 2),
('OLED', 3),
('QLED', 3);

--Insertion des clients
INSERT INTO Clients(nom, prenom, date_naissance, ville, portable, fixe) VALUES
('Martin', 'Lucas', '1998-05-12', 'Paris', '0601020304', '0140203040'),
('Bernard', 'Emma', '1995-11-02', 'Lyon', '0602030405', NULL),
('Dubois', 'Hugo', '2000-01-15', 'Marseille', '0603040506', '0491020304'),
('Thomas', 'Lea', '1997-08-20', 'Lille', '0604050607', NULL),
('Robert', 'Nathan', '1993-03-30', 'Paris', '0605060708', '0145060708'),
('Richard', 'Sarah', '1999-09-17', 'Bordeaux', '0606070809', NULL),
('Petit', 'Jules', '1996-06-21', 'Toulouse', '0607080910', '0561020304'),
('Durand', 'Camille', '1994-12-05', 'Nantes', '0608091011', NULL),
('Moreau', 'Louis', '1992-07-14', 'Paris', '0609101112', '0147080910'),
('Simon', 'Chloe', '2001-04-25', 'Nice', '0610111213', NULL);


--Insertion des articles
INSERT INTO Articles(designation, prix_ht, prix_ttc, description, id_categorie) VALUES
('Dell Inspiron 15', 700, 840, 'PC Portable Dell 15 pouces', 4),
('HP Pavilion', 650, 780, 'PC Portable HP', 4),
('MacBook Air', 1200, 1440, 'Ordinateur Apple', 4),
('Tour Gaming Asus', 1500, 1800, 'PC Gaming', 5),
('Clavier Logitech', 40, 48, 'Clavier mécanique', 6),
('Souris Logitech', 25, 30, 'Souris sans fil', 6),
('iPhone 15', 1100, 1320, 'Smartphone Apple', 7),
('Samsung Galaxy S24', 950, 1140, 'Smartphone Samsung', 7),
('iPad Air', 700, 840, 'Tablette Apple', 8),
('TV LG OLED', 1800, 2160, 'Télévision OLED 55 pouces', 9),
('TV Samsung QLED', 1600, 1920, 'Télévision QLED 65 pouces', 10),
('Ecran Samsung 27', 250, 300, 'Moniteur 27 pouces', 6),
('Casque Sony', 120, 144, 'Casque Bluetooth', 6),
('Webcam Logitech', 70, 84, 'Webcam Full HD', 6),
('Lenovo ThinkPad', 950, 1140, 'PC professionnel', 4);

--Insertion des commandes
INSERT INTO Commandes(date_cmd, statut, id_client) VALUES
('2025-01-10', 'VALIDEE', 1),
('2025-01-12', 'VALIDEE', 2),
('2025-01-15', 'ANNULEE', 3),
('2025-01-18', 'EN_COURS', 1),
('2025-01-20', 'VALIDEE', 4),
('2025-01-25', 'VALIDEE', 5),
('2025-02-01', 'EN_COURS', 6),
('2025-02-03', 'VALIDEE', 7),
('2025-02-05', 'VALIDEE', 8),
('2025-02-10', 'VALIDEE', 9),
('2025-02-15', 'ANNULEE', 10),
('2025-02-18', 'VALIDEE', 2),
('2025-02-20', 'VALIDEE', 3),
('2025-02-22', 'EN_COURS', 4),
('2025-02-25', 'VALIDEE', 5);

--Insertion des détails de commandes
INSERT INTO Details_commandes(id_commande, numero_ligne, id_article, quantite) VALUES
(1,1,1,1),
(1,2,5,2),
(1,3,6,1),

(2,1,7,1),
(2,2,13,1),

(3,1,10,1),

(4,1,3,1),
(4,2,5,1),
(4,3,12,2),

(5,1,8,1),
(5,2,6,2),

(6,1,4,1),
(6,2,14,1),

(7,1,9,1),

(8,1,2,1),
(8,2,5,1),
(8,3,6,1),

(9,1,11,1),

(10,1,15,1),
(10,2,12,2),

(11,1,7,1),

(12,1,1,1),
(12,2,13,2),

(13,1,10,1),
(13,2,14,1),

(14,1,8,1),
(14,2,6,1),

(15,1,3,1),
(15,2,5,2),
(15,3,12,1);

--Vérification des données
SELECT * FROM Clients;
SELECT * FROM Categories;
SELECT * FROM Articles;
SELECT * FROM Commandes;
SELECT * FROM Details_commandes;
