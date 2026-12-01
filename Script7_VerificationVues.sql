SPOOL "C:\temp\SOF_VUES_VERIFICATION.log"

-- Lorsque nous lançons le script, l'affichage n'est pas vraiment celui qu'on attendait. On a essayé de trouver une solution, mais comme on ne l'a pas vu en cours, on n'a pas voulu rajouter des trucs hors-sujet par rapport au programme. On sait pourtant qu'il existe des méthodes pour afficher les résultats de manière beaucoup plus propre. 


-- Ce script teste les accès de chaque rôle et affiche les résultats des vues.

-- GESTIONNAIRE_STOCK --

PROMPT -- CONNEXION GESTIONNAIRE_STOCK 

CONNECT GESTION_STOCK_SOF/STOCK2026
SHOW USER;

-- Stock global par entrepôt

SELECT * FROM V_STOCK_GLOBAL ORDER BY NOM_ENTREPOT, SKU;

-- Produits en rupture ou sous seuil à commander

SELECT * FROM V_PRODUITS_RUPTURE ORDER BY TYPE_ALERTE, QUANTITE_A_COMMANDER DESC;

-- Top ventes pour anticiper les réappros

SELECT * FROM V_TOP_VENTES WHERE ROWNUM <= 20;

-- Performance des fournisseurs

SELECT * FROM V_PERFORMANCE_FOURNISSEURS ORDER BY TAUX_RECEPTION_PCT DESC;

-- COMMERCIAL --

PROMPT -- CONNEXION COMMERCIAL 

CONNECT COMMERCIAL_SOF/COMMERCIAL2026
SHOW USER;

-- Top ventes et CA généré

SELECT * FROM V_TOP_VENTES;

-- CA mensuel avec évolution
SELECT * FROM V_CA_MENSUEL ORDER BY ANNEE DESC, MOIS DESC;

-- Panier moyen par segment client
SELECT * FROM V_PANIER_MOYEN ORDER BY PANIER_MOYEN_TTC DESC;

-- Avis produits pour le pilotage e-réputation
SELECT * FROM V_AVIS_PRODUITS WHERE NB_AVIS_TOTAL > 0 ORDER BY NOTE_MOYENNE ASC;

-- Suivi livraisons (litiges commerciaux)
SELECT * FROM V_SUIVI_LIVRAISONS ORDER BY DATE_DERNIER_EVENEMENT DESC;

-- SERVICE_CLIENT --

PROMPT -- CONNEXION SERVICE_CLIENT 

CONNECT SERVICE_CLIENT_SOF/SERVICECLIENT2026
SHOW USER;

-- Commandes du jour à surveiller
SELECT * FROM V_COMMANDES_JOUR ORDER BY DATE_COMMANDE DESC;

-- Suivi d'une livraison 
SELECT * FROM V_SUIVI_LIVRAISONS;

-- Avis clients à modérer
SELECT * FROM V_AVIS_PRODUITS WHERE NB_AVIS_EN_ATTENTE > 0 ORDER BY NB_AVIS_EN_ATTENTE DESC;

-- Top ventes pour répondre aux questions produits
SELECT * FROM V_TOP_VENTES WHERE ROWNUM <= 10;

-- PREPARATEUR --

PROMPT -- CONNEXION PREPARATEUR 

CONNECT PREPARATEUR_SOF/PREPARATEUR2026
SHOW USER;

-- Commandes à préparer aujourd'hui
SELECT * FROM V_COMMANDES_JOUR ORDER BY ID_COMMANDE;

-- Vérifier le stock avant prélèvement
SELECT * FROM V_STOCK_GLOBAL;

-- Alertes rupture pendant la préparation
SELECT * FROM V_PRODUITS_RUPTURE WHERE TYPE_ALERTE = 'RUPTURE TOTALE';

-- Suivi des colis expédiés
SELECT * FROM V_SUIVI_LIVRAISONS ORDER BY DATE_EXPEDITION DESC;

-- ADMINISTRATEUR -- 

PROMPT -- CONNEXION ADMINISTRATEUR 

CONNECT ADMINISTRATEUR_SOF/ADMIN2026
SHOW USER;

-- Vue complète de toutes les vues disponibles

SELECT * FROM V_STOCK_GLOBAL;

SELECT * FROM V_PRODUITS_RUPTURE;

SELECT * FROM V_TOP_VENTES;

SELECT * FROM V_COMMANDES_JOUR;

SELECT * FROM V_CA_MENSUEL;

SELECT * FROM V_PANIER_MOYEN;

SELECT * FROM V_AVIS_PRODUITS;

SELECT * FROM V_SUIVI_LIVRAISONS;

SELECT * FROM V_PERFORMANCE_FOURNISSEURS;

SPOOL OFF 