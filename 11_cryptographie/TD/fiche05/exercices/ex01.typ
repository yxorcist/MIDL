// source-note: Photos reçues le 28 décembre 2026 ; compléments calculés explicitement signalés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 5 — Exercice 1 — Sacs à dos faciles

Un sac à dos $A=(a_1,...,a_n)$ est facile si sa suite est supercroissante : chaque terme après le premier est strictement supérieur à la somme de tous les précédents. La décomposition d'un poids représentable est alors unique et se calcule de manière gloutonne, du plus grand poids au plus petit.

- $A_1=(6,14,29,50,108)$ : $6<14$, $20<29$, $49<50$, $99<108$. Facile.
- $A_2=(537,923,942,1074,1277,1416,3482,3531)$ : $537+923=1460>942$. Non facile.

Compléments calculés à partir du sujet :

- $A_3=(13,32,60,112,227,454,911,1817)$ : les sommes précédentes sont successivement 13, 45, 105, 217, 444, 898, 1809, toutes strictement inférieures au terme suivant. Facile.
- $A_4=(17,27,63,113,237,451)$ : $17+27+63+113+237=457>451$. Non facile.
