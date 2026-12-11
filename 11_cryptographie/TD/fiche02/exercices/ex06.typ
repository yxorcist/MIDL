// source-note: Correction manuscrite du 7 décembre 2026, recoupée avec le TD imprimé transmis précédemment.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 2 — Exercice 6 — Équations modulaires

#table(columns: 3, align: center,[*Équation*],[*$ZZ/6 ZZ$*],[*$ZZ/7 ZZ$*],
[$5x=4$],[$x=2$],[$x=5$],
[$2x=4$],[$x in {2,5}$],[$x=2$],
[$2x=5$],[Aucune solution],[$x=6$])

La photo traite notamment $2x=4$ par table des restes. Les autres résultats sont vérifiés ou complétés à partir de l'énoncé.

Règle générale : $a x equiv b$ modulo $n$ admet des solutions si et seulement si $d=op("pgcd")(a,n)$ divise $b$. Dans ce cas, il y a exactement $d$ classes solutions modulo $n$. On divise simultanément $a$, $b$ et le module $n$ par $d$, puis on inverse le coefficient réduit.

== Tables des restes (nouveau lot)

#table(columns: 7,align:center,[$x$],[0],[1],[2],[3],[4],[5],[$2x$ mod 6],[0],[2],[4],[0],[2],[4])

#table(columns: 8,align:center,[$x$],[0],[1],[2],[3],[4],[5],[6],[$2x$ mod 7],[0],[2],[4],[6],[1],[3],[5],[$5x$ mod 7],[0],[5],[3],[1],[6],[4],[2])

Dans $ZZ$, les solutions de $2x equiv 4$ modulo 6 sont $x=2+3k$, $k in ZZ$. Les classes modulo 6 sont donc 2 et 5. Le tableau montre aussi que 5 n'est jamais atteint par $2x$ modulo 6.
