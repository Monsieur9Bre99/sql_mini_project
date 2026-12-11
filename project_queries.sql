USE SQLAM1DAT;
GO
    /*
     =================================================
     -----------    Reporting commercial    ----------
     ================================================
     */

--  Fonction centrale de reporting commercial

-- DROP FUNCTION IF EXISTS dbo.fn_LignesVentes;
-- GO 

CREATE OR ALTER FUNCTION dbo.fn_LignesVentes (
        @DateDebut DATE,
        @DateFin DATE,
        @Statut VARCHAR(20)
    ) RETURNS TABLE AS RETURN (
        SELECT 
            cli.id_client,
            cli.nom,
            cli.prenom,

            cmd.id_commande,
            cmd.date_cmd,
            cmd.statut,
            
            det.id_article,
            art.designation,
            art.prix_ht,
            det.quantite,

            art.id_categorie,
            cat.libelle AS categorie,

            -- Calcul du montant HT de la ligne
            det.quantite * art.prix_ht AS montant_ligne

        FROM Clients cli

            INNER JOIN Commandes cmd ON cli.id_client = cmd.id_client

            INNER JOIN Details_commandes det ON cmd.id_commande = det.id_commande

            INNER JOIN Articles art ON det.id_article = art.id_article

            INNER JOIN Categories cat ON art.id_categorie = cat.id_categorie

    WHERE
        -- Date de début 
        (@DateDebut IS NULL OR cmd.date_cmd >= @DateDebut)

        -- Date de fin 
        AND (@DateFin IS NULL OR cmd.date_cmd <= @DateFin)

        -- Statut 
        AND (@Statut IS NULL OR cmd.statut = @Statut)
    );
GO 

--  Test de la fonction 
SELECT *
FROM dbo.fn_LignesVentes('2025-01-01', '2025-12-31', 'VALIDEE');

-- CTE pour calculer les 6 KPI de ventes

WITH VentesValidees AS (
    SELECT *
    FROM dbo.fn_LignesVentes(NULL, NULL, 'VALIDEE')
),
TotauxCommandes AS (
    SELECT id_commande,
        SUM(montant_ligne) AS montant_commande
    FROM VentesValidees
    GROUP BY id_commande
),
KPI_Ventes AS (
    SELECT COUNT(DISTINCT id_commande) AS nombre_commandes,
        SUM(quantite) AS quantite_totale,
        SUM(montant_ligne) AS chiffre_affaires_ht
    FROM VentesValidees
)
SELECT (
        SELECT COUNT(*)
        FROM Clients
    ) AS nombre_clients,
    k.nombre_commandes,
    (
        SELECT COUNT(*)
        FROM Articles
    ) AS nombre_articles,
    COALESCE(k.quantite_totale, 0) AS quantite_totale,
    COALESCE(k.chiffre_affaires_ht, 0) AS chiffre_affaires_ht,
    COALESCE(
        (
            SELECT AVG(montant_commande)
            FROM TotauxCommandes
        ),
        0
    ) AS panier_moyen
FROM KPI_Ventes k;

-- Segmentation des clients en fonction de leur chiffre d'affaires
;
WITH VentesValidees AS (
    SELECT *
    FROM dbo.fn_LignesVentes(NULL, NULL, 'VALIDEE')
),
StatistiquesClients AS (
    SELECT id_client,
        COUNT(DISTINCT id_commande) AS nombre_commandes,
        SUM(quantite) AS quantite_totale,
        SUM(montant_ligne) AS chiffre_affaires_ht
    FROM VentesValidees
    GROUP BY id_client
)
SELECT cli.id_client,
    cli.nom,
    cli.prenom,
    COALESCE(sc.nombre_commandes, 0) AS nombre_commandes,
    COALESCE(sc.quantite_totale, 0) AS quantite_totale,
    COALESCE(sc.chiffre_affaires_ht, 0) AS chiffre_affaires_ht,
    CASE
        WHEN COALESCE(sc.chiffre_affaires_ht, 0) > 10000 THEN 'GOLD'
        WHEN COALESCE(sc.chiffre_affaires_ht, 0) >= 5000 THEN 'SILVER'
        ELSE 'BRONZE'
    END AS categorie_client
FROM Clients cli
    LEFT JOIN StatistiquesClients sc ON cli.id_client = sc.id_client
ORDER BY chiffre_affaires_ht DESC;
GO

/* 
====================================================================
     Fonctions reutilisables construites a partir de fn_LignesVentes
==================================================================== 
*/

/* */
    CREATE
    OR ALTER FUNCTION dbo.fn_KPI (
        @DateDebut DATE = NULL,
        @DateFin DATE = NULL,
        @Statut VARCHAR(20) = 'VALIDEE'
    ) RETURNS TABLE AS RETURN (
        WITH Ventes AS (
            SELECT *
            FROM dbo.fn_LignesVentes(@DateDebut, @DateFin, @Statut)
        ),
        Commandes AS (
            SELECT id_commande,
                SUM(montant_ligne) AS montant_commande
            FROM Ventes
            GROUP BY id_commande
        )
        SELECT (
                SELECT COUNT(*)
                FROM dbo.Clients
            ) AS nombre_clients,
            (
                SELECT COUNT(*)
                FROM Commandes
            ) AS nombre_commandes,
            (
                SELECT COUNT(*)
                FROM dbo.Articles
            ) AS nombre_articles,
            COALESCE(
                (
                    SELECT SUM(quantite)
                    FROM Ventes
                ),
                0
            ) AS quantite_totale,
            COALESCE(
                (
                    SELECT SUM(montant_ligne)
                    FROM Ventes
                ),
                0
            ) AS chiffre_affaires_ht,
            COALESCE(
                (
                    SELECT AVG(montant_commande)
                    FROM Commandes
                ),
                0
            ) AS panier_moyen
    );
GO
    /* Segmentation de tous les clients */
    CREATE
    OR ALTER FUNCTION dbo.fn_SegmentationClients (
        @DateDebut DATE = NULL,
        @DateFin DATE = NULL,
        @Statut VARCHAR(20) = 'VALIDEE'
    ) RETURNS TABLE AS RETURN (
        WITH StatistiquesClients AS (
            SELECT id_client,
                COUNT(DISTINCT id_commande) AS nombre_commandes,
                SUM(quantite) AS quantite_totale,
                SUM(montant_ligne) AS chiffre_affaires_ht
            FROM dbo.fn_LignesVentes(@DateDebut, @DateFin, @Statut)
            GROUP BY id_client
        )
        SELECT cli.id_client,
            cli.nom,
            cli.prenom,
            COALESCE(sc.nombre_commandes, 0) AS nombre_commandes,
            COALESCE(sc.quantite_totale, 0) AS quantite_totale,
            COALESCE(sc.chiffre_affaires_ht, 0) AS chiffre_affaires_ht,
            CASE
                WHEN COALESCE(sc.chiffre_affaires_ht, 0) > 10000 THEN 'GOLD'
                WHEN COALESCE(sc.chiffre_affaires_ht, 0) >= 5000 THEN 'SILVER'
                ELSE 'BRONZE'
            END AS categorie_client
        FROM dbo.Clients AS cli
            LEFT JOIN StatistiquesClients AS sc ON sc.id_client = cli.id_client
    );
GO
    /* Analyse des ventes par categorie */
    CREATE
    OR ALTER FUNCTION dbo.fn_VentesParCategorie (
        @DateDebut DATE = NULL,
        @DateFin DATE = NULL,
        @Statut VARCHAR(20) = 'VALIDEE'
    ) RETURNS TABLE AS RETURN (
        WITH VentesCategories AS (
            SELECT id_categorie,
                categorie AS libelle,
                COUNT(DISTINCT id_article) AS nombre_articles_vendus,
                SUM(quantite) AS quantite_totale_vendue,
                SUM(montant_ligne) AS chiffre_affaires_ht
            FROM dbo.fn_LignesVentes(@DateDebut, @DateFin, @Statut)
            GROUP BY id_categorie,
                categorie
        )
        SELECT cat.id_categorie,
            cat.libelle,
            COALESCE(vc.nombre_articles_vendus, 0) AS nombre_articles_vendus,
            COALESCE(vc.quantite_totale_vendue, 0) AS quantite_totale_vendue,
            COALESCE(vc.chiffre_affaires_ht, 0) AS chiffre_affaires_ht
        FROM dbo.Categories AS cat
            LEFT JOIN VentesCategories AS vc ON vc.id_categorie = cat.id_categorie
    );
GO
    /* Top N des articles par client */
    CREATE
    OR ALTER FUNCTION dbo.fn_TopArticlesParClient (
        @Top INT,
        @DateDebut DATE = NULL,
        @DateFin DATE = NULL,
        @Statut VARCHAR(20) = 'VALIDEE'
    ) RETURNS TABLE AS RETURN (
        WITH ArticlesAchetes AS (
            SELECT id_client,
                nom,
                prenom,
                id_article,
                designation,
                SUM(quantite) AS quantite_totale_commandee,
                SUM(montant_ligne) AS chiffre_affaires_ht
            FROM dbo.fn_LignesVentes(@DateDebut, @DateFin, @Statut)
            GROUP BY id_client,
                nom,
                prenom,
                id_article,
                designation
        ),
        ArticlesClasses AS (
            SELECT *,
                ROW_NUMBER() OVER (
                    PARTITION BY id_client
                    ORDER BY quantite_totale_commandee DESC,
                        chiffre_affaires_ht DESC,
                        id_article
                ) AS classement
            FROM ArticlesAchetes
        )
        SELECT id_client,
            nom,
            prenom,
            id_article,
            designation,
            quantite_totale_commandee,
            chiffre_affaires_ht,
            classement
        FROM ArticlesClasses
        WHERE classement <= @Top
    );
GO
    /* Procedure finale : quatre jeux de resultats */
    CREATE
    OR ALTER PROCEDURE dbo.sp_RapportCommercial @Top INT = 3,
    @DateDebut DATE = NULL,
    @DateFin DATE = NULL,
    @Statut VARCHAR(20) = 'VALIDEE' AS BEGIN
SET NOCOUNT ON;
IF @Top IS NULL
OR @Top <= 0 THROW 50001,
'Le parametre @Top doit etre strictement positif.',
1;
IF @DateDebut IS NOT NULL
AND @DateFin IS NOT NULL
AND @DateDebut > @DateFin THROW 50002,
'La date de debut doit etre anterieure ou egale a la date de fin.',
1;
SELECT *
FROM dbo.fn_KPI(@DateDebut, @DateFin, @Statut);
SELECT s.*,
    ROW_NUMBER() OVER (
        ORDER BY s.chiffre_affaires_ht DESC,
            s.id_client
    ) AS classement_row_number,
    RANK() OVER (
        ORDER BY s.chiffre_affaires_ht DESC
    ) AS classement_rank,
    DENSE_RANK() OVER (
        ORDER BY s.chiffre_affaires_ht DESC
    ) AS classement_dense_rank
FROM dbo.fn_SegmentationClients(@DateDebut, @DateFin, @Statut) AS s
ORDER BY s.chiffre_affaires_ht DESC,
    s.id_client;
SELECT *
FROM dbo.fn_VentesParCategorie(@DateDebut, @DateFin, @Statut)
ORDER BY chiffre_affaires_ht DESC,
    id_categorie;
SELECT *
FROM dbo.fn_TopArticlesParClient(@Top, @DateDebut, @DateFin, @Statut)
ORDER BY id_client,
    classement;
END;
GO


SELECT * FROM dbo.fn_LignesVentes('2025-01-01', '2025-12-31', 'VALIDEE');
     EXEC dbo.sp_RapportCommercial @Top = 3;
     EXEC dbo.sp_RapportCommercial @Top = 2,
     @DateDebut = '2025-01-01', @DateFin = '2025-01-31';