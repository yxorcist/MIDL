// source-confidence: high
// source-note: photos du lot 11.56.53, pages 11. Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. 

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 7 — Égalité des intégrales de f et f²

Soit $f:[0,1]->RR$ continue, $0<=f<=1$, et supposons que
$
integral_0^1 f=integral_0^1 f^2.
$
On a $f(1-f)>=0$ sur $[0,1]$. La fonction $f-f^2$ est donc continue et positive, et par linéarité
$
integral_0^1 (f-f^2)=0.
$
Par non-dégénérescence de l'intégrale des fonctions continues positives, $f-f^2=0$. Donc, pour tout $t in [0,1]$,
$
f(t)^2=f(t) <=> f(t) in {0,1}.
$
Par le TVI, l'image $f([0,1])$ est un intervalle. Comme elle est incluse dans ${0,1}$, elle ne contient qu'un seul élément. Ainsi $f$ est identiquement nulle ou identiquement égale à 1. Réciproquement ces deux constantes satisfont les hypothèses.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. Notes manuscrites, lot 11.56.53, pages 11. 
]
