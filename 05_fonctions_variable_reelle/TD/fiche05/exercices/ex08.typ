// source-confidence: high
// source-note: photos du lot 11.56.53, pages 11. Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. 

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 8 — Inégalité de Cauchy–Schwarz intégrale

Soit $f:[0,1]->RR$ continue et strictement positive. Posons $g=sqrt(f)$ et $h=1/sqrt(f)$. Ces deux fonctions sont continues par opérations sur les fonctions continues.

Cauchy–Schwarz pour les intégrales donne
$
(integral_0^1 g h)^2<=(integral_0^1 g^2)(integral_0^1 h^2).
$
Or $g h=1$, $g^2=f$ et $h^2=1/f$. Donc
$
(integral_0^1 f)(integral_0^1 1/f)>=1.
$

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. Notes manuscrites, lot 11.56.53, pages 11. 
]
