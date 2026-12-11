// source-note: Nouveau lot de photographies manuscrites du 7 décembre 2026 ; compléments calculés signalés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 3 — Exercice 6 — Indicatrice d'Euler

L'indicatrice d'Euler $phi(n)$ compte les entiers $k$ tels que $1<=k<=n$ et $op("pgcd")(k,n)=1$. Elle compte aussi les classes inversibles de $ZZ/n ZZ$.

== Question 1

#table(columns: 11,align:center,[$n$],[1],[2],[3],[4],[5],[6],[7],[8],[9],[10],[$phi(n)$],[1],[1],[2],[2],[4],[2],[6],[4],[6],[4])

== Question 2

Pour $p$ premier et $k>=1$, $phi(p^k)=p^k-p^(k-1)$, car les seuls entiers non premiers avec $p^k$ sont les multiples de $p$. Si $op("pgcd")(a,b)=1$, $phi(a b)=phi(a)phi(b)$.

$ phi(25)=5^2-5=20. $
$ phi(100)=phi(2^2)phi(5^2)=(4-2)(25-5)=40. $

== Question 3

$ phi(40)=phi(2^3)phi(5)=(8-4) times 4=16. $

Complément : les représentants inversibles modulo 40 sont les entiers entre 1 et 39 qui ne sont divisibles ni par 2 ni par 5 :

$ 1,3,7,9,11,13,17,19,21,23,27,29,31,33,37,39. $

Attention : il s'agit d'entiers premiers _avec 40_, et non des seize premiers nombres premiers. Certains, par exemple 9 et 21, sont composés.

Formule générale (complément) : si $n=product_i p_i^(alpha_i)$, alors $phi(n)=product_i p_i^(alpha_i-1)(p_i-1)$.
