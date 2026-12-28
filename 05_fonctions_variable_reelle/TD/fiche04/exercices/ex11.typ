// source-confidence: high
// source-note: photos du lot 11.56.53, pages 04. Énoncé TD04_fonctions-derivables.pdf vérifié dans Google Drive ; 

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 4 — Exercice 11 — Série exponentielle

Soit $f(x)=e^x$ et $S_n=sum_(k=0)^n 1/k!$ pour $n in NN$.

== 1. Inégalité de Taylor–Lagrange

Pour tout $k in NN$, $f^(k)(x)=e^x$, et pour tout $x in [0,1]$, $abs(f^(k)(x))<=e$. D'après l'inégalité de Taylor–Lagrange entre 0 et 1 à l'ordre $n$,
$
abs(f(1)-sum_(k=0)^n f^(k)(0)/k!)<=e/(n+1)!.
$
Comme $f^(k)(0)=1$, on obtient
$
abs(e-S_n)<=e/(n+1)!.
$

== 2. Somme de la série

Puisque $e/(n+1)!->0$, le théorème des gendarmes donne $S_n->e$. Autrement dit,
$
sum_(k=0)^infinity 1/k! = e.
$

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD04_fonctions-derivables.pdf vérifié dans Google Drive ; Notes manuscrites, lot 11.56.53, pages 04. 
]
