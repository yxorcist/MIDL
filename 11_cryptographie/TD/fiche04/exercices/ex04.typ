// source-note: Photos reçues le 28 décembre 2026 ; compléments calculés explicitement signalés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 4 — Exercice 4 — Une clé non inversible

$ f(x) equiv 6x+5 quad (mod 26). $

== 1. Tableau (complément calculé)

#table(columns: 14,align:center,
[Clair],[A],[B],[C],[D],[E],[F],[G],[H],[I],[J],[K],[L],[M],
[Chiffré],[F],[L],[R],[X],[D],[J],[P],[V],[B],[H],[N],[T],[Z],
[Clair],[N],[O],[P],[Q],[R],[S],[T],[U],[V],[W],[X],[Y],[Z],
[Chiffré],[F],[L],[R],[X],[D],[J],[P],[V],[B],[H],[N],[T],[Z])

== 2 et 3. Pourquoi cette clé est incorrecte

$op("pgcd")(6,26)=2$. De plus, $f(x+13) equiv f(x)$ modulo 26. Il y a donc des collisions et l'inverse de 6 modulo 26 n'existe pas. Impossible de définir une clé de déchiffrement pour tous les messages.

== 4. Valeurs interdites

$26=2 times 13$. Les coefficients non inversibles sont ceux divisibles par 2 ou par 13. Parmi les représentants 0 à 25, ce sont les pairs et 13 : 14 valeurs. Les autres sont les 12 unités, conformément à $phi(26)=12$.
