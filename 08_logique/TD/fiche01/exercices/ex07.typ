// source-confidence: high for the five transcribed premises and derivation.
// source-update: sujet imprimé du 25 novembre 2026 : olivier dans la cour avant, chêne dans la cour arrière.
// source-note: photo 9.06.00 PM (3).jpeg, exercice 7, énigme du trésor.
// source-verification: semantic entailment of TP checked from premises 1–4; no conclusion about TG follows without ARC.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 1 — Exercice 7 — Énigme du trésor

== Traduction des propositions

Les abréviations sont reprises de la copie :

- *MLAC* : la maison est située près d'un lac.
- *TC* : le trésor est dans la cuisine.
- *AVO* : l'arbre dans la cour avant est un olivier.
- *ARC* : l'arbre dans la cour arrière est un chêne.
- *TP* : le trésor est enterré sous le poteau.
- *TG* : le trésor est dans le garage.

Les cinq informations notées sont :

1. Si la maison est près d'un lac, alors le trésor n'est pas dans la cuisine.
2. Si l'arbre de la cour avant est un olivier, alors le trésor est dans la cuisine.
3. La maison est près d'un lac.
4. Soit l'arbre de la cour avant est un olivier, soit le trésor est sous le poteau.
5. Si l'arbre de la cour arrière est un chêne, alors le trésor est dans le garage.

Sous forme logique :

$
"MLAC" => not "TC"
$

$
"AVO" => "TC"
$

$
"MLAC"
$

$
"AVO" or "TP"
$

$
"ARC" => "TG".
$

== Raisonnement par tables de vérité

Les cinq prémisses sont supposées vraies. On élimine progressivement les lignes incompatibles avec une prémisse ou une valeur déjà fixée. Il n'est pas nécessaire de construire la table globale des $2^6=64$ valuations.

=== Étape 1 — Fixer TC

La prémisse 3 impose $ "MLAC"=1 $. On utilise la prémisse 1 : $ "MLAC" => not "TC" $ doit valoir 1.

#table(
  columns: 4,
  align: center,
  inset: 4pt,
  [*MLAC*], [*TC*], [*$"MLAC" => not "TC"$*], [*Ligne*],
  [1], [1], [0], [Exclue],
  [1], [0], [1], [*Compatible*],
  [0], [1], [1], [Exclue],
  [0], [0], [1], [Exclue],
)

La seule ligne compatible donne $ "TC"=0 $.

=== Étape 2 — Fixer AVO

On sait désormais que $ "TC"=0 $. La prémisse 2 impose que $ "AVO" => "TC" $ vaille 1.

#table(
  columns: 4,
  align: center,
  inset: 4pt,
  [*AVO*], [*TC*], [*$"AVO" => "TC"$*], [*Ligne*],
  [1], [1], [1], [Exclue],
  [1], [0], [0], [Exclue],
  [0], [1], [1], [Exclue],
  [0], [0], [1], [*Compatible*],
)

La seule ligne compatible donne $ "AVO"=0 $.

=== Étape 3 — Fixer TP

On sait que $ "AVO"=0 $. La prémisse 4 impose que $ "AVO" or "TP" $ vaille 1.

#table(
  columns: 4,
  align: center,
  inset: 4pt,
  [*AVO*], [*TP*], [*$"AVO" or "TP"$*], [*Ligne*],
  [1], [1], [1], [Exclue],
  [1], [0], [1], [Exclue],
  [0], [1], [1], [*Compatible*],
  [0], [0], [0], [Exclue],
)

La seule ligne compatible donne $ "TP"=1 $.

#block(width: 100%, stroke: 0.8pt, inset: 8pt, radius: 3pt)[
  *Bilan des valeurs imposées :*
  $ "MLAC"=1, quad "TC"=0, quad "AVO"=0, quad "TP"=1 $
  Le trésor est nécessairement sous le poteau.
]

== Étape 4 — Examiner la prémisse isolée

La prémisse 5, $ "ARC" => "TG" $, ne partage aucune variable avec les quatre premières. Les contraintes forment deux groupes indépendants :

$ "MLAC" - "TC" - "AVO" - "TP" quad | quad "ARC" - "TG" $

Le schéma indique uniquement les variables reliées par une prémisse, pas des implications supplémentaires.

#table(
  columns: 4,
  align: center,
  inset: 4pt,
  [*ARC*], [*TG*], [*$"ARC" => "TG"$*], [*Ligne*],
  [1], [1], [1], [*Compatible*],
  [1], [0], [0], [Exclue],
  [0], [1], [1], [*Compatible*],
  [0], [0], [1], [*Compatible*],
)

Trois lignes restent compatibles. En particulier, TG vaut 0 dans une ligne et 1 dans deux lignes. Aucune valeur unique de TG ne peut être déduite.

== Conclusion et méthode à retenir

- TP est vraie dans toutes les valuations satisfaisant les prémisses : elle est logiquement déductible.
- TG est indéterminée : elle peut être vraie ou fausse. Indéterminé ne signifie pas faux.
- L'exclusivité de la cachette ne peut être démontrée sans hypothèse supplémentaire.

*Méthode : propagation de contraintes.* Partir des valeurs connues, conserver les lignes compatibles des tables locales, fixer les valeurs imposées, puis répéter. Repérer les groupes de variables indépendants évite des calculs inutiles. Les tables ci-dessus correspondent respectivement au modus ponens, au modus tollens et au syllogisme disjonctif pour les trois premières étapes.
