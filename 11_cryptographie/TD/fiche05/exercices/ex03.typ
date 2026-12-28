// source-note: Photos reçues le 28 décembre 2026 ; compléments calculés explicitement signalés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 3 — Construction d'un sac à dos

$ A=(2,3,17,25,91). $

+ On vérifie $2<3$, $2+3<17$, $2+3+17<25$, $2+3+17+25<91$. La suite est supercroissante.
+ $2+3+17+25+91=138<139$. Le module $N=139$ est acceptable.
+ Pour $E=17$, on a $139=8 times 17+3$, $17=5 times 3+2$, $3=2+1$. Donc $op("pgcd")(139,17)=1$ et $1=6 times 139-49 times 17$.
+ En multipliant chaque poids par 17 modulo 139 : $A'=(34,51,11,8,18)$.
+ Le facilitateur est $D equiv -49 equiv 90$ modulo 139.
+ La partie publique est $(A',139)$.
+ Pour $C=93$, $93 times 90 equiv 30$ modulo 139. L'algorithme glouton donne $30=25+3+2$. Le mot de cinq bits est 11010.
