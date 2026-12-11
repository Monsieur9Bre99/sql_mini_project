## Mini-projet de synthèse :  Reporting commercial

## Contexte

Vous travaillez pour une entreprise de vente en ligne. La direction commerciale souhaite disposer d'un rapport permettant d'analyser l'activité de l'entreprise à partir des données de la base.

## Contraintes

Pour réaliser ce reporting, vous devrez :

     1. utiliser au moins une CTE ;

     2. utiliser au moins une fonction analytique;

     3. créer une fonction table lorsque cela apporte une réutilisation du code ;

     4. créer une procédure stockée générant le rapport final.

Afin de rendre les traitements réutilisables et faciles à maintenir, certaines requêtes devront être encapsulées dans des fonctions table, puis regroupées au sein d'une procédure stockée chargée de générer le rapport complet.

## Travail demandé

### 1. Les indicateurs (KPI)

    1. Nombre de clients ;

    2. Nombre de commandes ;

    3. Nombre d'articles référencés ;

    4. Quantité totale vendue ;
    
    5. Chiffre d'affaires HT ;

    6. Panier moyen d'une commande.

### 2. Segmentation des clients

Pour chaque client :

     1. son identité ;

     2. le nombre de commandes ;

     3. la quantité totale achetée ;

     4. le chiffre d'affaires réalisé.

Ajouter une colonne Catégorie selon les règles suivantes :

***(1) GOLD :*** chiffre d'affaires supérieur à 10 000 

***(2) SILVER :*** chiffre d'affaires compris entre 5 000  et 10 000 

***(3) BRONZE :*** chiffre d'affaires inférieur à 5 000 

## 3. Analyse des ventes

Pour chaque catégorie d'articles :

     1. le libellé de la catégorie ;

     2. le nombre d'articles vendus ;

     3. la quantité totale vendue ;

     4. le chiffre d'affaires HT réalisé.

## 4. Classement des ventes

Le paramètre **@Top** permettra de choisir le nombre d'articles à retourner par client

     1. les articles achetés ;

     2. la quantité totale commandée ;

     3. un classement obtenu à l'aide de **ROW_NUMBER()**.

## 5. Procédure de reporting

Créer une procédure stockée **sp_RapportCommercial** permettant d'exécuter successivement les différents traitements créés précédemment afin de produire un rapport complet comprenant :

     1. les KPI (Key Performance Indicator) ;

     2. la segmentation des clients ;

     3. l'analyse des ventes par catégorie ;

     4. le Top N des articles par client.

## Bonus

I. Ajouter deux paramètres à la procédure : **@DateDebut** et **@DateFin** afin de limiter le rapport aux commandes comprises dans cette période.

II. Ajouter également un classement des meilleurs clients selon leur chiffre d'affaires en utilisant :

 1. **ROW_NUMBER()**

 2. **RANK()**

 3. **DENSE_RANK()**


## Compétences mobilisées

Au travers de ce mini-projet, vous mettrez en œuvre les notions étudiées durant la formation :

- les jointures (**JOIN**) ;

- les fonctions d'agrégation (**SUM**, **COUNT**, **AVG**, etc.) ;

- les regroupements (**GROUP BY**) ;

- les expressions de table communes (**CTE**) ;

- les fonctions analytiques (**OVER**, **PARTITION BY**, **ROW_NUMBER**) ;

- les fonctions table ;

- les procédures stockées.

L'objectif est de produire un reporting commercial complet, structuré et réutilisable, répondant à un besoin métier réaliste.
