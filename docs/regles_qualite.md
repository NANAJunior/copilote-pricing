# Règles de qualité — Projet 1

| Contrôle | Résultat observé | Règle retenue |
|---|---|---|
| Périodes couvertes | 2011 (à partir du 31/05) et 2014 (jusqu'au 30/06) partielles | Garder. Comparaisons uniquement sur périodes identiques (mêmes mois, ou 12 mois glissants) |
| Intégrité des relations (6 contrôles) | 0 anomalie | Garder les contrôles comme tests automatiques (projet 2) |
| Cohérence des montants (3 contrôles) | 0 anomalie | Idem. Toute anomalie future → rejet dans rej_order_lines |
| Valeurs suspectes (quantité, prix, remise, doublons, dates) | 0 anomalie | Idem. Toute anomalie future → rejet |
| Coût absent à la date de vente | 64 lignes, 25 produits, vendus après la fin de leur historique de coût (29/05/2013) | Garder. Appliquer le dernier coût connu, avec un indicateur cout_estime = vrai |
| Prix catalogue absent à la date | Mêmes 64 lignes | Même règle : dernier prix catalogue connu + indicateur |
| Ventes sous le coût | 21 829 lignes (18 %), toutes chez les revendeurs, surtout les vélos | Pas une erreur : garder. Indicateur vente_sous_cout pour l'analyse et les alertes |
| Remise revendeur intégrée au prix unitaire | Prix revendeur = 59,4 % du catalogue, remise enregistrée 0,6 % | Calculer une remise canal = 1 − prix unitaire / prix catalogue, distincte de la remise promotionnelle |