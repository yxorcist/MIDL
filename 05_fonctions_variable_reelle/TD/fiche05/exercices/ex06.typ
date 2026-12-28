// source-confidence: high
// source-note: photos du lot 11.56.53, pages 10. Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. 

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 6 — Dérivation d’une intégrale à bornes variables

Soit $f(x)=integral_(2x)^(x^2) e^(-t^2) dif t$ pour $x in RR$.

La fonction $phi:t|->e^(-t^2)$ étant continue sur $RR$, elle possède une primitive $Phi$ par le théorème fondamental de l'analyse (TFA). Ainsi
$
f(x)=Phi(x^2)-Phi(2x).
$
Par composition, $f$ est dérivable sur $RR$ et
$
f'(x)=2x Phi'(x^2)-2Phi'(2x)
=2x e^(-x^4)-2 e^(-4x^2).
$
Le TFA s'applique également lorsque la borne supérieure est inférieure à la borne inférieure, avec l'intégrale orientée.

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. Notes manuscrites, lot 11.56.53, pages 10. 
]
