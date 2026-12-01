SPOOL "C:\temp\SOF_GestionDesDroits.log"

-- ============================================================
-- PROJET : STOCKOVERFLOW
-- Nazma NAZIR HUSSAIN
-- DESCRIPTION : Création des tablespaces, de l'utilisateur STOCKOVERFLOW, des rôles métier 
-- DATE : 30 Avril 2026
-- ============================================================

PROMPT ============================================================
PROMPT -- CONNEXION COMPTE SYSTEM
PROMPT ============================================================

-- Ici, vous devez vous connecter à votre compte SYSTEM avec votre mot de passe
-- CONNECT SYSTEM/xxx
-- SHOW USER

-- ================================================================
PROMPT -- ETAPE 1 : CREATION DES TABLESPACES AVEC LE COMPTE SYSTEM
-- ================================================================

-- Tablespace principal pour stocker les données de l'application
CREATE TABLESPACE STOCKOVERFLOW_DATA DATAFILE 'C:\apps\oradata\PISE\StockOverFlow_Data_1.dbf' SIZE 512M SEGMENT SPACE MANAGEMENT AUTO;

-- Tablespace dédié aux index pour optimiser les performances de recherche
CREATE TABLESPACE STOCKOVERFLOW_INDEX DATAFILE 'C:\apps\oradata\PISE\StockOverFlow_Index_1.dbf' SIZE 256M SEGMENT SPACE MANAGEMENT AUTO;

PROMPT -- Tablespaces STOCKOVERFLOW_DATA et STOCKOVERFLOW_INDEX crees.

-- ================================================================
PROMPT -- ETAPE 2 : CREATION DE L'UTILISATEUR STOCKOVERFLOW
-- ================================================================

CREATE USER STOCKOVERFLOW IDENTIFIED BY SOF2026;

-- Droits systeme pour creer les objets de la base

GRANT CONNECT, RESOURCE TO STOCKOVERFLOW;

GRANT CREATE TABLE TO STOCKOVERFLOW;

GRANT CREATE VIEW TO STOCKOVERFLOW;

GRANT CREATE ANY INDEX TO STOCKOVERFLOW;

GRANT CREATE PUBLIC SYNONYM TO STOCKOVERFLOW;

GRANT DROP PUBLIC SYNONYM TO STOCKOVERFLOW;

GRANT CREATE SEQUENCE TO STOCKOVERFLOW;

GRANT CREATE TRIGGER TO STOCKOVERFLOW;

-- Tablespace par defaut et quotas

ALTER USER STOCKOVERFLOW DEFAULT TABLESPACE STOCKOVERFLOW_DATA;

ALTER USER STOCKOVERFLOW QUOTA UNLIMITED ON STOCKOVERFLOW_DATA;

ALTER USER STOCKOVERFLOW QUOTA UNLIMITED ON STOCKOVERFLOW_INDEX;

PROMPT -- L'utilisateur STOCKOVERFLOW a ete cree et configure.

-- =================================================================
PROMPT -- ETAPE 3 : CREATION DES ROLES METIER AVEC LE COMPTE SYSTEM
-- =================================================================

-- Les roles sont créés depuis SYSTEM car c'est le super administrateur Oracle (DBA de Production), responsable de la gestion centralisée de tous les accès à la base de données.

-- Rôle administrateur : accès complet à toutes les tables

CREATE ROLE ADMINISTRATEUR;

-- Rôle gestionnaire de stock : gestion des stocks, entrepôts et mouvements

CREATE ROLE GESTIONNAIRE_STOCK;

-- Rôle commercial : gestion des promotions, codes promo et commandes

CREATE ROLE COMMERCIAL;

-- Rôle service client : consultation des commandes et modération des avis

CREATE ROLE SERVICE_CLIENT;

-- Rôle préparateur : préparation des commandes et gestion des colis

CREATE ROLE PREPARATEUR;

PROMPT -- Les 5 roles metier ont ete crees.

SPOOL OFF


