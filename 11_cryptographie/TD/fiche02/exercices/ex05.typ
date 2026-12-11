// source-note: Correction manuscrite du 7 décembre 2026, recoupée avec le TD imprimé transmis précédemment.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 2 — Exercice 5 — Inverses multiplicatifs

Dans $ZZ/n ZZ$, la classe de $a$ est inversible si et seulement si $op("pgcd")(a,n)=1$. Si $a u+n v=1$, alors $a u equiv 1$ modulo $n$.

#table(columns: 3, align: center,[*Modulo*],[*Inversibles*],[*Inverses respectifs*],
[7],[$1,2,3,4,5,6$],[$1,4,5,2,3,6$],
[8],[$1,3,5,7$],[$1,3,5,7$])

Modulo 8, les nombres pairs ne sont pas inversibles. Par exemple $2 times 4 equiv 0$ alors que $4 != 0$ dans cet anneau. Les quatre nombres impairs sont leurs propres inverses.

Pour 5 modulo 26 : $26=5 times 5+1$, donc $5^(-1) equiv -5 equiv 21$ modulo 26. (Calcul complété.)

Pour 22 modulo 79 :

$ 79=3 times 22+13 $
$ 22=13+9 $
$ 13=9+4 $
$ 9=2 times 4+1 $

En remontant : $1=3 times 9-2 times 13=3 times 22-5 times 13=18 times 22-5 times 79$.

Donc $22^(-1) equiv 18$ modulo 79.

== Variante manuscrite : inverse de 22 modulo 75

Le nouveau lot indique explicitement 75 (distinct de 79 ci-dessus). On conserve les deux calculs.

$ 75=3 times 22+9, quad 22=2 times 9+4, quad 9=2 times 4+1. $
$ 1=9-2 times 4=5 times 9-2 times 22 $
$ =5 times 75-17 times 22. $

Ainsi $22^(-1) equiv -17 equiv 58$ modulo 75. Vérification : $22 times 58=1276=17 times 75+1$.
