// source-note: Correction manuscrite du 7 décembre 2026, recoupée avec le TD imprimé transmis précédemment.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 2 — Exercice 3 — PGCD et entiers premiers entre eux

== Couples numériques

$ 5633=4847+786 $
$ 4847=6 times 786+131 $
$ 786=6 times 131 $

Donc $op("pgcd")(4847,5633)=131$ : ils ne sont pas premiers entre eux.

$ 5617=6 times 813+739 $
$ 813=739+74 $
$ 739=9 times 74+73 $
$ 74=73+1 $

Donc $op("pgcd")(5617,813)=1$.

== Expressions en fonction de n

Par Bézout, il suffit de trouver une combinaison entière égale à 1 ou -1.

- $(n+1)-n=1$.
- $9(2n+1)-2(9n+4)=1$.
- $3(5n-3)-5(3n-2)=1$.

Les trois couples sont premiers entre eux.

== Méthode d'Euclide des notes

$ 9n+4=4(2n+1)+n $
$ 2n+1=2 times n+1 $

La seconde égalité donne un reste 1 lorsque $n>=2$ ; pour $n=1$, le PGCD est immédiatement 1. De même, pour $n>=3$ :

$ 5n-3=(3n-2)+(2n-1) $
$ 3n-2=(2n-1)+(n-1) $
$ 2n-1=2(n-1)+1 $

Pour $n=1$ ou $n=2$, l'identité de Bézout précédente suffit. Elle évite toute discussion de cas et reste vraie pour tout entier $n$.
