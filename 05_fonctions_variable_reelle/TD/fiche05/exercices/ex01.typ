// source-confidence: high
// source-note: photos du lot 11.56.53, pages 05. Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. 

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 1 — Fonctions en escalier et intégrale de la partie entière

== Remarque préliminaire des notes (hors énoncé) : une fonction qui n'est pas en escalier

Soit $h:[0,1]->RR$ donnée par $h(0)=0$ et $h(x)=floor(1/x)$ pour $x>0$. Elle n'est pas en escalier : une fonction en escalier sur un segment ne prend qu'un nombre fini de valeurs, alors que $h(1/n)=n$ pour tout $n in NN^*$.

== Partie entière : exercice officiel

La fonction $x|->floor(x)$ est en escalier sur $[sqrt(2)/2,pi+1]$ car
$
sqrt(2)/2<1<2<3<4<pi+1
$
est une subdivision adaptée. Les valeurs constantes sur les intervalles ouverts successifs sont $0,1,2,3,4$ ; les valeurs aux points de subdivision ne changent pas l'intégrale.

$
integral_(sqrt(2)/2)^(pi+1) floor(x) dif x
&=0(1-sqrt(2)/2)+1(2-1)+2(3-2) \
&quad +3(4-3)+4(pi+1-4) \
&=4pi-6.
$

#block(stroke: 0.6pt + gray, inset: 8pt)[
  *Provenance.* Énoncé TD05_integrales-sur-un-segment.pdf vérifié dans Google Drive. Notes manuscrites, lot 11.56.53, pages 05. 
]
