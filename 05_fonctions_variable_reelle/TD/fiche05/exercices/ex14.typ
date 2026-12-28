// source-confidence: high
// source-note: photos du lot 11.56.53, pages 21. Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. 

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 14 — Taylor avec reste intégral

Soit $f(x)=ln(1+x^2)$ pour $x in RR$. On a
$
f'(x)=2x/(1+x^2), quad f''(x)=2(1-x^2)/(1+x^2)^2.
$
La formule de Taylor avec reste intégral à l'ordre 1 entre 0 et 1 donne
$
f(1)=f(0)+f'(0)+integral_0^1 (1-t)f''(t) dif t.
$
Comme $f(0)=f'(0)=0$,
$
ln 2=2 integral_0^1 ((1-t)^2(1+t))/(1+t^2)^2 dif t.
$
Finalement,
$
(ln 2)/2=integral_0^1 ((1-t)^2(1+t))/(1+t^2)^2 dif t.
$

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. Notes manuscrites, lot 11.56.53, pages 21. 
]
