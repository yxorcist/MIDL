// source-note: photographies du 25 novembre 2026 ; énoncé TD1 2026–2027 et notes manuscrites.
// Complété le 5 décembre 2026 : table de vérité et raisonnement par l'absurde.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 1 — Exercice 8 — Modélisation

Un logicien dit toujours la vérité et affirme :

- J'aime Marie ou j'aime Anne.
- Si j'aime Marie, alors j'aime Anne.

== Modélisation

$M$ : « j'aime Marie » ; $A$ : « j'aime Anne ».

Les deux prémisses doivent être vraies simultanément. On étudie donc

$ F = (M or A) and (M => A). $

== Méthode 1 — Table de vérité

#table(
  columns: 6,
  align: center,
  inset: 5pt,
  [$M$], [$A$], [$M or A$], [$M => A$], [$F$], [*Compatible ?*],
  [1], [1], [1], [1], [1], [*Oui*],
  [1], [0], [1], [0], [0], [Non],
  [0], [1], [1], [1], [1], [*Oui*],
  [0], [0], [0], [1], [0], [Non],
)

Les colonnes $F$ et $A$ sont identiques : $F equiv A$.

*Conclusion.* Il aime nécessairement Anne. Il peut aimer les deux ou uniquement Anne. On ne peut pas déterminer la valeur de $M$.

== Méthode 2 — Raisonnement par l'absurde

Supposons $A=0$. En substituant cette valeur dans $F$ :

$ F(0/A) equiv M and (M => 0) $
$ quad equiv M and not M $
$ quad equiv bot. $

Cette contradiction montre qu'aucune valuation satisfaisant les deux prémisses ne peut donner $A=0$. Puisque les prémisses sont consistantes, on en déduit $A=1$.

== À retenir

- Pour étudier plusieurs prémisses supposées vraies, former leur conjonction et conserver uniquement les lignes où elle vaut 1.
- Une proposition est déductible si elle vaut 1 dans toutes les valuations compatibles.
- Une hypothèse qui rend la conjonction inconsistante ($bot$) peut être éliminée.
- L'implication $M => A$ est vraie lorsque $M=0$, quelle que soit la valeur de $A$ : elle impose une condition uniquement lorsque $M=1$.
