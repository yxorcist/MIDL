// source-note: Photos reçues le 28 décembre 2026 ; compléments calculés explicitement signalés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 4 — RSA

Clé publique $(N,E)=(247,11)$, facilitateur privé $D=59$.

== 1. Chiffrement

Pour $M=100$, on calcule $100^11$ modulo 247 par exponentiation rapide, avec $11=8+2+1$.

#table(columns:5,align:center,[$k$],[0],[1],[2],[3],
[$100^(2^k)$ mod 247],[100],[120],[74],[42])

$ 100^11 equiv 100 times 120 times 42 equiv 120 quad (mod 247). $

Alice transmet 120 à Bob.

== 2. Déchiffrement

$247=13 times 19$, donc $phi(247)=12 times 18=216$.
$11 times 59=649 equiv 1$ modulo 216.

Le calcul demandé est $52^59$ modulo 247. Complément calculé par carrés successifs :

#table(columns:7,align:center,[$k$],[0],[1],[2],[3],[4],[5],
[$52^(2^k)$ mod 247],[52],[234],[169],[156],[130],[104])

$59=32+16+8+2+1$. On obtient $52^59 equiv 143$ modulo 247. Le message clair est 143.
