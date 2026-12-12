// Preuve simplifiée à partir de la copie manuscrite et de l'énoncé.
// Les justifications géométriques de b) et c) sont explicitées.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= Exercice 10 — Couverture d'un échiquier

Pour tout entier $n >= 1$, peut-on recouvrir les échiquiers suivants avec des triminos en L ?

== a) $3 times 2^n$

Posons $P(n)$ : « un échiquier de dimensions $3 times 2^n$ est recouvrable par des triminos ».

*Initialisation.* Pour $n=1$, deux triminos en L recouvrent le rectangle $3 times 2$ :

#align(center)[
  #grid(
    columns: (18pt, 18pt),
    rows: (18pt, 18pt, 18pt),
    gutter: 0pt,
    ..(rgb("#bdd4ee"), rgb("#bdd4ee"), rgb("#f2c99a"), rgb("#bdd4ee"), rgb("#f2c99a"), rgb("#f2c99a")).map(c => rect(width: 18pt, height: 18pt, fill: c, stroke: 0.5pt)),
  )
]

Donc $P(1)$ est vraie.

*Hérédité.* Supposons $P(n)$ vraie. Puisque

$
2^(n+1)=2^n+2^n,
$

le rectangle $3 times 2^(n+1)$ se découpe en deux rectangles de dimensions $3 times 2^n$. Chacun est recouvrable par hypothèse de récurrence. Leur réunion est donc recouvrable, d'où $P(n+1)$.

*Conclusion.* Par récurrence, $P(n)$ est vraie pour tout $n >= 1$.

== b) $6 times 2^n$

Puisque $6=3+3$, on découpe l'échiquier en deux rectangles $3 times 2^n$, recouvrables d'après a). Donc l'échiquier entier est recouvrable.

== c) $6^n times 6^n$

Pour $n >= 1$, $6^n$ est divisible par $3$ et par $2$.

On découpe les lignes en groupes de trois et les colonnes en groupes de deux. On obtient ainsi $(6^n/3) times (6^n/2)$ rectangles de dimensions $3 times 2$, chacun recouvrable d'après l'initialisation de a).

Donc l'échiquier entier est recouvrable.

*Conclusion générale :* oui dans les trois cas, pour tout entier $n >= 1$.

