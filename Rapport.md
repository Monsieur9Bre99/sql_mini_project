# RAPPORT : REPORTING COMMERCIAL 
       
### Base de données : SQLAM1DAT
### SGBD            : SQL Server

```
                    sp_RapportCommercial
                             |
        ------------------------------------------------
        |                    |              |          |
     fn_KPI()      fn_Segmentation()   fn_Ventes()   fn_Top()
        |                    |              |          |
        ------------------------------------------------
                             |
                     fn_LignesVentes()
                             |
        ------------------------------------------------
        |            |             |           |       |
     Clients    Commandes    Détails    Articles   Catégories 
```

## 1. Indicateurs clés — Exécution complète

| Indicateur | Résultat |
|---|---:|
| Nombre de clients | 10 |
| Nombre de commandes validées | 10 |
| Nombre d'articles référencés | 15 |
| Quantité totale vendue | 27 |
| Chiffre d'affaires HT | 12 700,00 € |
| Panier moyen | 1 270,00 € |

## 2. Segmentation des clients — Exécution complète

| ID client | Nom | Prénom | Commandes | Quantité achetée | CA HT | Segment |
|---:|---|---|---:|---:|---:|---|
| 5 | Robert | Nathan | 2 | 6 | 3 100,00 € | BRONZE |
| 2 | Bernard | Emma | 2 | 5 | 2 160,00 € | BRONZE |
| 3 | Dubois | Hugo | 1 | 2 | 1 870,00 € | BRONZE |
| 8 | Durand | Camille | 1 | 1 | 1 600,00 € | BRONZE |
| 9 | Moreau | Louis | 1 | 3 | 1 450,00 € | BRONZE |
| 4 | Thomas | Lea | 1 | 3 | 1 000,00 € | BRONZE |
| 1 | Martin | Lucas | 1 | 4 | 805,00 € | BRONZE |
| 7 | Petit | Jules | 1 | 3 | 715,00 € | BRONZE |
| 6 | Richard | Sarah | 0 | 0 | 0,00 € | BRONZE |
| 10 | Simon | Chloe | 0 | 0 | 0,00 € | BRONZE |

### Règles de segmentation

| Segment | Chiffre d'affaires HT |
|---|---:|
| GOLD | Supérieur à 10 000 € |
| SILVER | De 5 000 € à 10 000 € inclus |
| BRONZE | Inférieur à 5 000 € |

## 3. Analyse des ventes par catégorie — Exécution complète

| ID catégorie | Catégorie | Articles distincts vendus | Quantité totale vendue | CA HT |
|---:|---|---:|---:|---:|
| 4 | PC Portable | 4 | 5 | 4 200,00 € |
| 7 | Smartphones | 2 | 2 | 2 050,00 € |
| 9 | OLED | 1 | 1 | 1 800,00 € |
| 10 | QLED | 1 | 1 | 1 600,00 € |
| 6 | Accessoires | 5 | 17 | 1 550,00 € |
| 5 | PC Fixe | 1 | 1 | 1 500,00 € |
| 1 | Informatique | 0 | 0 | 0,00 € |
| 2 | Téléphones | 0 | 0 | 0,00 € |
| 3 | TV | 0 | 0 | 0,00 € |
| 8 | Tablettes | 0 | 0 | 0,00 € |

## 4. Top 3 des articles par client — Exécution complète

Le classement est effectué séparément pour chaque client. Il est fondé sur la quantité totale commandée, puis sur le chiffre d'affaires HT en cas d'égalité.

| ID client | Client | ID article | Article | Quantité commandée | CA HT | Rang |
|---:|---|---:|---|---:|---:|---:|
| 1 | Lucas Martin | 5 | Clavier Logitech | 2 | 80,00 € | 1 |
| 1 | Lucas Martin | 1 | Dell Inspiron 15 | 1 | 700,00 € | 2 |
| 1 | Lucas Martin | 6 | Souris Logitech | 1 | 25,00 € | 3 |
| 2 | Emma Bernard | 13 | Casque Sony | 3 | 360,00 € | 1 |
| 2 | Emma Bernard | 7 | iPhone 15 | 1 | 1 100,00 € | 2 |
| 2 | Emma Bernard | 1 | Dell Inspiron 15 | 1 | 700,00 € | 3 |
| 3 | Hugo Dubois | 10 | TV LG OLED | 1 | 1 800,00 € | 1 |
| 3 | Hugo Dubois | 14 | Webcam Logitech | 1 | 70,00 € | 2 |
| 4 | Lea Thomas | 6 | Souris Logitech | 2 | 50,00 € | 1 |
| 4 | Lea Thomas | 8 | Samsung Galaxy S24 | 1 | 950,00 € | 2 |
| 5 | Nathan Robert | 5 | Clavier Logitech | 2 | 80,00 € | 1 |
| 5 | Nathan Robert | 4 | Tour Gaming Asus | 1 | 1 500,00 € | 2 |
| 5 | Nathan Robert | 3 | MacBook Air | 1 | 1 200,00 € | 3 |
| 7 | Jules Petit | 2 | HP Pavilion | 1 | 650,00 € | 1 |
| 7 | Jules Petit | 5 | Clavier Logitech | 1 | 40,00 € | 2 |
| 7 | Jules Petit | 6 | Souris Logitech | 1 | 25,00 € | 3 |
| 8 | Camille Durand | 11 | TV Samsung QLED | 1 | 1 600,00 € | 1 |
| 9 | Louis Moreau | 12 | Ecran Samsung 27 | 2 | 500,00 € | 1 |
| 9 | Louis Moreau | 15 | Lenovo ThinkPad | 1 | 950,00 € | 2 |

## 5. Exécution avec filtre de dates

Une seconde exécution de la procédure a été exportée avec un filtre de dates. Les dates exactes des paramètres ne figurent pas dans le fichier de résultats fourni ; elles ne sont donc pas précisées ici.

### 5.1 Indicateurs clés

| Indicateur | Résultat |
|---|---:|
| Nombre de clients | 10 |
| Nombre de commandes validées | 4 |
| Nombre d'articles référencés | 15 |
| Quantité totale vendue | 11 |
| Chiffre d'affaires HT | 4 595,00 € |
| Panier moyen | 1 148,75 € |

### 5.2 Segmentation des clients

| ID client | Nom | Prénom | Commandes | Quantité achetée | CA HT | Segment | Rang |
|---:|---|---|---:|---:|---:|---|---:|
| 5 | Robert | Nathan | 1 | 2 | 1 570,00 € | BRONZE | 1 |
| 2 | Bernard | Emma | 1 | 2 | 1 220,00 € | BRONZE | 2 |
| 4 | Thomas | Lea | 1 | 3 | 1 000,00 € | BRONZE | 3 |
| 1 | Martin | Lucas | 1 | 4 | 805,00 € | BRONZE | 4 |
| 3 | Dubois | Hugo | 0 | 0 | 0,00 € | BRONZE | 5 |
| 6 | Richard | Sarah | 0 | 0 | 0,00 € | BRONZE | 6 |
| 7 | Petit | Jules | 0 | 0 | 0,00 € | BRONZE | 7 |
| 8 | Durand | Camille | 0 | 0 | 0,00 € | BRONZE | 8 |
| 9 | Moreau | Louis | 0 | 0 | 0,00 € | BRONZE | 9 |
| 10 | Simon | Chloe | 0 | 0 | 0,00 € | BRONZE | 10 |

### 5.3 Ventes par catégorie

| ID catégorie | Catégorie | Articles distincts vendus | Quantité totale vendue | CA HT |
|---:|---|---:|---:|---:|
| 7 | Smartphones | 2 | 2 | 2 050,00 € |
| 5 | PC Fixe | 1 | 1 | 1 500,00 € |
| 4 | PC Portable | 1 | 1 | 700,00 € |
| 6 | Accessoires | 4 | 7 | 345,00 € |
| 1 | Informatique | 0 | 0 | 0,00 € |
| 2 | Téléphones | 0 | 0 | 0,00 € |
| 3 | TV | 0 | 0 | 0,00 € |
| 8 | Tablettes | 0 | 0 | 0,00 € |
| 9 | OLED | 0 | 0 | 0,00 € |
| 10 | QLED | 0 | 0 | 0,00 € |

### 5.4 Top 3 des articles par client

| ID client | Client | ID article | Article | Quantité commandée | CA HT | Rang |
|---:|---|---:|---|---:|---:|---:|
| 1 | Lucas Martin | 5 | Clavier Logitech | 2 | 80,00 € | 1 |
| 1 | Lucas Martin | 1 | Dell Inspiron 15 | 1 | 700,00 € | 2 |
| 2 | Emma Bernard | 7 | iPhone 15 | 1 | 1 100,00 € | 1 |
| 2 | Emma Bernard | 13 | Casque Sony | 1 | 120,00 € | 2 |
| 4 | Lea Thomas | 6 | Souris Logitech | 2 | 50,00 € | 1 |
| 4 | Lea Thomas | 8 | Samsung Galaxy S24 | 1 | 950,00 € | 2 |
| 5 | Nathan Robert | 4 | Tour Gaming Asus | 1 | 1 500,00 € | 1 |
| 5 | Nathan Robert | 14 | Webcam Logitech | 1 | 70,00 € | 2 |

## 6. Éléments SQL mis en œuvre

| Élément | Utilisation dans le projet |
|---|---|
| Fonction table | Centralisation des lignes de ventes et des filtres |
| CTE (`WITH`) | Préparation et agrégation des données |
| Fonctions d'agrégation | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX` |
| Fonction analytique | `ROW_NUMBER`, `RANK`, `DENSE_RANK` |
| Jointures | Liaison des clients, commandes, détails, articles et catégories |
| Fonctions table valorisées | Réutilisation des traitements de reporting |
| Procédure stockée | Génération des différents jeux de résultats |
| Paramètres | Top N et filtre de dates |

## 7. Exécution
