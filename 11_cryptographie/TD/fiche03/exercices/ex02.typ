// source-note: Correction manuscrite du 7 décembre 2026, recoupée avec le TD imprimé transmis précédemment.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 3 — Exercice 2 — Petit théorème de Fermat

Si $p$ est premier et $p$ ne divise pas $a$, alors $a^(p-1) equiv 1$ modulo $p$.

- $11$ est premier et $15 equiv 4$ modulo 11. Donc $15^10 equiv 1$ modulo 11.
- $13$ est premier et $15 equiv 2$ modulo 13. Donc $15^12 equiv 1$ modulo 13.

Ainsi $15^60=(15^10)^6=(15^12)^5$. Les entiers 11 et 13 divisent chacun $15^60-1$ et sont premiers entre eux. Leur produit 143 divise donc $15^60-1$.

$ 15^60 equiv 1 quad (mod 143). $

== Applications et rappels du nouveau lot

Pour $a in {1,2,...,10}$, $a^10 equiv 1$ modulo 11. De même, $15^12 equiv 1$ modulo 13, donc $13 divides (15^12-1)$.

Théorème d'Euler : si $n>=1$ et $op("pgcd")(a,n)=1$, alors $a^(phi(n)) equiv 1$ modulo $n$. Ici $143=11 times 13$ et $phi(143)=10 times 12=120$. Comme $op("pgcd")(15,143)=1$, Euler donne $15^120 equiv 1$ modulo 143. En revanche, la conclusion plus forte $15^60 equiv 1$ résulte de Fermat et de Gauss, comme montré ci-dessus.

Corollaire du lemme de Gauss : si $p divides a$, $q divides a$ et $op("pgcd")(p,q)=1$, alors $p q divides a$. En effet, $a=p a'=q a''$ implique $p divides q a''$ ; Gauss donne $p divides a''$, donc $a''=p k$ et $a=q p k$.
