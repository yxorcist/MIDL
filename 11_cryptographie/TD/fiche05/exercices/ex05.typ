// source-note: Photos reçues le 28 décembre 2026 ; compléments calculés explicitement signalés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 5 — Construction d'une clé RSA

+ $N=13 times 23=299$, $phi(N)=12 times 22=264$.
+ $264=6 times 41+18$, et $op("pgcd")(41,18)=1$ ; 41 convient. En revanche 72 ne convient pas, car $op("pgcd")(264,72)=24$.
+ Pour $E=83$, l'algorithme d'Euclide étendu donne $1=83 times 35-264 times 11$. D'où le facilitateur $D=35$.
+ La partie publique est $(N,E)=(299,83)$. On conserve secrets $p,q,phi(N),D$.
