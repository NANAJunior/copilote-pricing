# Politique tarifaire — Adventure Works (version 1, 2026)

Montants en dollars US, devise de la base AdventureWorks. Marges calculées sur le coût standard en vigueur à la date de vente. Valable à partir du 01/01/2026.

## 1. Objet et périmètre

Cette politique fixe les marges, les remises, le positionnement concurrentiel et les arrondis pour les quatre catégories (Vélos, Composants, Vêtements, Accessoires) et les deux canaux (Internet, Revendeurs). Elle sert de référence aux contrôles automatiques, aux alertes et aux recommandations de prix.

## 2. Constats de départ (2011-2014)

| Catégorie | Canal | CA net (M$) | Marge réelle | Marge sans remise | Remise canal moyenne |
|---|---|---|---|---|---|
| Vélos | Revendeurs | 66,33 | **−1,5 %** | 40,8 % | 41,2 % |
| Vélos | Internet | 28,32 | 40,6 % | 40,6 % | 0 % |
| Composants | Revendeurs | 11,80 | 8,8 % | 45,3 % | 40,0 % |
| Vêtements | Revendeurs | 1,78 | 13,1 % | 49,6 % | 41,3 % |
| Vêtements | Internet | 0,34 | 40,1 % | 40,1 % | 0 % |
| Accessoires | Revendeurs | 0,57 | 34,3 % | 61,9 % | 41,3 % |
| Accessoires | Internet | 0,70 | 62,6 % | 62,6 % | 0 % |

- Les revendeurs reçoivent une remise canal uniforme d'environ 40 %, quelle que soit la catégorie. Elle est intégrée dans le prix unitaire et non dans le champ remise.
- Cette remise uniforme ignore la structure de coût : elle dépasse la marge brute des vélos, dont le coût représente 59 % du prix catalogue.
- Résultat : 62 % des lignes vélos vendues aux revendeurs sont sous le coût (environ 3,16 M$ de pertes sur ces lignes), et le premier poste de CA de l'entreprise a une marge négative.
- Internet vend au prix catalogue, sans remise, avec des marges saines.

## 3. Objectifs de marge

| Catégorie | Canal | Marge cible | Marge minimale | Justification |
|---|---|---|---|---|
| Vélos | Revendeurs | 15 % | **10 %** | Coût élevé (59 % du catalogue) : la marge plancher fixe le plafond de remise |
| Vélos | Internet | 40 % | 30 % | Maintenir le niveau actuel (40,6 %) |
| Composants | Revendeurs | 15 % | 10 % | Marge actuelle 8,8 %, à remonter progressivement |
| Vêtements | Revendeurs | 20 % | 15 % | Marge actuelle 13,1 %, juste sous le plancher |
| Vêtements | Internet | 40 % | 30 % | Maintenir le niveau actuel (40,1 %) |
| Accessoires | Revendeurs | 35 % | 25 % | Catégorie à forte marge : préserver la rentabilité actuelle (34,3 %) |
| Accessoires | Internet | 60 % | 45 % | Maintenir le niveau actuel (62,6 %) |

## 4. Remises

Règle de calcul : remise totale maximale = 1 − (coût / prix catalogue) / (1 − marge minimale), arrondie vers le bas.

| Catégorie | Canal | Remise canal max | Remise promo max | Cumul max | Marge au cumul max |
|---|---|---|---|---|---|
| Vélos | Revendeurs | 32 % | 3 % | **34 %** | 10,3 % |
| Composants | Revendeurs | 37 % | 3 % | 39 % | 10,3 % |
| Vêtements | Revendeurs | 38 % | 5 % | 40 % | 16,0 % |
| Accessoires | Revendeurs | 42 % | 5 % | 45 % | 30,7 % |
| Vélos | Internet | 0 % | 10 % | 10 % | 34,0 % |
| Vêtements | Internet | 0 % | 10 % | 10 % | 33,4 % |
| Accessoires | Internet | 0 % | 20 % | 20 % | 53,2 % |

- La remise canal revendeur devient **différenciée par catégorie**, au lieu d'un taux uniforme d'environ 40 %.
- Toute remise au-delà du cumul maximal exige la validation écrite du responsable pricing.
- Aucune vente sous la marge minimale sans validation écrite et justification (compte stratégique, déstockage, lancement).

**Transition pour les vélos revendeurs** : passer de 41 % à 34 % en une fois représente une hausse de prix d'environ 13 % pour les revendeurs. La baisse est donc progressive : 38 % au premier trimestre, puis 34 % au troisième trimestre, avec un suivi des volumes par revendeur.

**Impact estimé (vélos revendeurs)** : à volume constant, la marge passerait d'environ −1,0 M$ à environ +7,7 M$. Même avec 20 % de volume en moins, elle resterait positive (environ +6,2 M$). L'hypothèse de volume constant est optimiste : la sensibilité des volumes au prix sera mesurée au projet 5.

## 5. Positionnement concurrentiel

Indice de prix = notre prix public / prix moyen des concurrents × 100.

| Catégorie | Fourchette cible | Logique |
|---|---|---|
| Vélos | 95 – 105 | Achat réfléchi et comparé : rester aligné sur le marché |
| Composants | 95 – 110 | Compatibilité technique : légère prime acceptable |
| Vêtements | 90 – 105 | Forte concurrence : rester au marché ou en dessous |
| Accessoires | 95 – 115 | Achat d'impulsion, peu comparé : prime possible |

Ces fourchettes sont des hypothèses de départ, à revoir après le relevé des prix concurrents (étape 8).

## 6. Règles d'arrondi des prix publics

- Prix de 100 $ ou plus : dizaine supérieure moins 0,01 (exemple : 3 578,27 → 3 579,99).
- Prix sous 100 $ : unité supérieure moins 0,01 (exemple : 8,62 → 8,99).
- L'arrondi ne doit jamais faire passer un prix sous la marge minimale.

## 7. Gouvernance

- Responsable : responsable pricing (validation des exceptions et des remises hors plafond).
- Revue de la politique : trimestrielle, à partir des alertes et du tableau de bord.
- Exceptions : tracées (client, produit, remise accordée, motif, validateur).
- Version de référence : fichier `data/reference/raw_pricing_policy.csv` ; toute modification crée une nouvelle date `valid_from`.

## 8. Règles d'alerte dérivées (projet 2)

- Marge d'une catégorie et d'un canal sous la marge minimale.
- Remise canal, promotionnelle ou cumulée au-delà du plafond.
- Vente unitaire sous le coût standard.
- Indice de prix hors de la fourchette cible.