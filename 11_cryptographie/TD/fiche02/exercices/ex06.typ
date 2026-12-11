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
