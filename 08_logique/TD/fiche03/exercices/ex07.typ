// source-note: TD3 imprimé 2026–2027, page 3.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 3 — Exercice 7

$ F = (exists x P(x)) => (forall x P(x)) $

Montrons que $F$ est vraie dans toute interprétation dont le domaine contient un seul élément.

Soit $D={d}$. Les deux quantificateurs portent sur le même et unique élément $d$.

- $exists x P(x)$ est vraie si et seulement si $P(d)$ est vraie.
- $forall x P(x)$ est vraie si et seulement si $P(d)$ est vraie.

Par conséquent, dans cette interprétation, $F$ a la même valeur de vérité que $P(d) => P(d)$.

#table(columns: (auto,auto,auto,auto), align: center,
[$P(d)$], [$exists x P(x)$], [$forall x P(x)$], [$F$],
[0], [0], [0], [1],
[1], [1], [1], [1],
)

Dans les deux cas, la formule est vraie. Le choix de l'interprétation de $P$ est quelconque : la propriété est démontrée pour tout domaine à un élément.

Attention : cela ne démontre pas la validité sur tous les domaines.


== Contre-modèle lorsque le domaine contient au moins deux éléments

Les notes manuscrites (lot 11.57.42, page 01) complètent le résultat : dans $D={1,2}$, choisir $P^M={1}$. On a $exists x P(x)$ vrai et $forall x P(x)$ faux, donc $F$ est fausse. Plus généralement, pour un domaine contenant au moins deux éléments, un prédicat vrai pour un seul élément fournit un contre-modèle.

Par la méthode des tableaux : la négation de $F$ se réécrit $(exists x P(x)) and (exists x not P(x))$. Deux témoins distincts $a,b$ donnent la branche ouverte $P(a), not P(b)$. Elle correspond au contre-modèle précédent.

