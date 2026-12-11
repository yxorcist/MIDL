// source-note: Correction manuscrite du 7 décembre 2026, recoupée avec le TD imprimé transmis précédemment.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 1 — Exercice 1 — Diviseurs

$ 120=2^3 times 3 times 5 $

Le nombre de diviseurs positifs est $(3+1)(1+1)(1+1)=16$ : chaque exposant peut varier indépendamment.

$ {1,2,3,4,5,6,8,10,12,15,20,24,30,40,60,120} $

Les diviseurs négatifs sont leurs opposés. Les multiples de 120 sont les éléments de $120 ZZ = {120 k : k in ZZ}$.

En général, si $n=product_i p_i^(alpha_i)$, le nombre de diviseurs positifs vaut $product_i (alpha_i+1)$.
