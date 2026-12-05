// source-confidence: high
// source-note: photo 9.06.00 PM (2).jpeg, exercice 5, table de vérité. Compléments issus de la résolution du 5 décembre 2026.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 1 — Exercice 5 — Équivalences par tables de vérité

== 1. Équivalence de l'implication et de sa contraposée

On compare les trois formules : $p => q$ (implication), $not q => not p$ (contraposée) et $not p or q$ (disjonction). On calcule d'abord les négations, puis les trois expressions à comparer.

#table(
 columns: 7,
 inset: 5pt,
 align: center,
 [$p$], [$q$], [$p => q$], [$not p$], [$not q$], [$not q => not p$], [$not p or q$],
 [1], [1], [1], [0], [0], [1], [1],
 [1], [0], [0], [0], [1], [0], [0],
 [0], [1], [1], [1], [0], [1], [1],
 [0], [0], [1], [1], [1], [1], [1],
)

Les trois colonnes de résultats coïncident : dans cet ordre des valuations, elles valent toutes $(1, 0, 1, 1)$. On obtient

$
(p => q) equiv (not q => not p) equiv (not p or q).
$

Il s'agit de *l'équivalence entre implication, contraposée et disjonction*.

*Attention aux erreurs de calcul.* Ne pas intervertir les colonnes $not p$ et $not q$. Ne pas oublier la colonne de l'implication initiale $p => q$ : comparer uniquement les deux dernières formules ne suffit pas à démontrer les trois équivalences.

== 2. Élément neutre de la conjonction

Le symbole $top$ désigne la constante vraie (valeur 1), qui est une tautologie. Son opposé $bot$ désigne la constante fausse (valeur 0). On compare $p$ avec $p and top$.

#table(
 columns: 3,
 align: center,
 [$p$], [$top$], [$p and top$],
 [1], [1], [1],
 [0], [1], [0],
)

On conclut :

$
p and top equiv p.
$

En programmation, cela correspond à ` (p && true) == p ` (pour une variable booléenne). La constante vraie est l'élément neutre de la conjonction.

À titre de comparaison, $p and bot equiv bot$.

== Méthode

Le symbole $equiv$ désigne ici l'équivalence logique (et non une congruence modulo) : $A equiv B$ si et seulement si $overline(v)(A)=overline(v)(B)$ pour toute valuation $v$.

Pour vérifier une équivalence, comparer les colonnes des deux formules pour les $2^n$ valuations des $n$ variables distinctes. Une seule ligne différente suffit à réfuter une équivalence ; l'égalité de toutes les lignes la démontre.
