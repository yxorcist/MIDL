// source-note: Correction manuscrite du 7 décembre 2026, recoupée avec le TD imprimé transmis précédemment.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 2 — Exercice 1 — Congruences

== Rappel

Pour $n>=1$, $a equiv b$ modulo $n$ signifie qu'il existe $q in ZZ$ tel que $a=b+q n$. La relation est symétrique car $b=a+(-q)n$. Dans la division euclidienne, $a=q n+r$ avec $0<=r<n$, donc $a equiv r$ modulo $n$.

== Modulo 7

$50 equiv 1$, $100 equiv 2$ et $2^3 equiv 1$ modulo 7.

#table(columns: (1fr, auto), [*Nombre*], [*Reste*],
[$50^100$],[1],[$100$],[2],[$100^3$],[1],[$50^100+100^100$],[3])

En effet $100=3 times 33+1$ pour l'exposant, donc $2^100 equiv 2$ modulo 7.

== Modulo 13

$100 equiv 9$, $27 equiv 1$, $127 equiv 10$ modulo 13.

$ 9^2 equiv 3, quad 9^4 equiv 3^2 equiv 9 quad (mod 13). $

#table(columns: (1fr, auto), [*Nombre*], [*Reste*],
[$100$],[9],[$27$],[1],[$127$],[10],[$100^4$],[9],[$27^4$],[1],[$27^2004$],[1])

Le reste de $100^4$ est 9, tandis que celui de $100^2$ est 3 ; le nouveau lot confirme ce calcul.
