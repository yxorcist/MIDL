// source-note: Correction manuscrite du 7 décembre 2026, recoupée avec le TD imprimé transmis précédemment.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 2 — Exercice 4 — Euclide étendu

On maintient l'invariant $r_i=a u_i+b v_i$. Initialiser $(r_0,u_0,v_0)=(a,1,0)$ et $(r_1,u_1,v_1)=(b,0,1)$. Pour $r_i != 0$, prendre le quotient euclidien $q_i$ de $r_(i-1)$ par $r_i$.

$ r_(i+1)=r_(i-1)-q_i r_i $
$ u_(i+1)=u_(i-1)-q_i u_i $
$ v_(i+1)=v_(i-1)-q_i v_i $

Le dernier reste non nul donne le PGCD et les coefficients de Bézout.

== a = 4847, b = 5633

#table(columns: 5, align: center,[i],[$u_i$],[$v_i$],[$q_i$],[$r_i$],
[0],[1],[0],[—],[4847],
[1],[0],[1],[0],[5633],
[2],[1],[0],[1],[4847],
[3],[-1],[1],[6],[786],
[4],[7],[-6],[6],[131],
[5],[-43],[37],[—],[0])

$ 4847 times 7-5633 times 6=131. $

== a = 5617, b = 813

#table(columns: 5, align: center,[i],[$u_i$],[$v_i$],[$q_i$],[$r_i$],
[0],[1],[0],[—],[5617],
[1],[0],[1],[6],[813],
[2],[1],[-6],[1],[739],
[3],[-1],[7],[9],[74],
[4],[10],[-69],[1],[73],
[5],[-11],[76],[73],[1],
[6],[813],[-5617],[—],[0])

$ -11 times 5617+76 times 813=1. $
