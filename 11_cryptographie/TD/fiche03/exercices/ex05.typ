// source-note: Nouveau lot de photographies manuscrites du 7 décembre 2026 ; compléments calculés signalés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 3 — Exercice 5 — Théorème chinois des restes

== Question 1

Résolvons le système $x equiv 3$ modulo 7 et $x equiv 5$ modulo 11. Les modules sont premiers entre eux.

On a $11 equiv 4$ modulo 7, et $4 times 2 equiv 1$ modulo 7. De même, $7 times 8=56 equiv 1$ modulo 11.

La construction du théorème chinois donne

$ x_0=3 times 11 times 2+5 times 7 times 8=346. $
$ x_0 equiv 38 quad (mod 77). $

Vérification : $38=5 times 7+3=3 times 11+5$.

Si $x$ est une autre solution, 7 et 11 divisent $x-38$. Par le corollaire du lemme de Gauss, $77 divides (x-38)$. Réciproquement tout entier de cette forme convient.

$ x=38+77k, quad k in ZZ. $

== Méthode générale

Pour $x equiv a$ modulo $m$ et $x equiv b$ modulo $n$, avec $op("pgcd")(m,n)=1$, chercher $u,v$ tels que $n u equiv 1$ modulo $m$ et $m v equiv 1$ modulo $n$. Alors $x equiv a n u+b m v$ modulo $m n$.

La question 2 est mentionnée « idem » dans les notes, sans données numériques visibles. Elle n'est pas inventée.
