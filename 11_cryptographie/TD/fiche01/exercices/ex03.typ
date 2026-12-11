// source-note: Correction manuscrite du 7 décembre 2026, recoupée avec le TD imprimé transmis précédemment.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 1 — Exercice 3 — Division euclidienne

Pour $a in ZZ$ et $b>=1$, il existe un unique couple $(q,r)$ tel que $a=b q+r$ et $0<=r<b$.

- Si $b=7$, alors $r in {0,1,2,3,4,5,6}$. Attention : 7 est exclu, contrairement à la liste manuscrite.
- Si $b=9$ et $q=-3$, alors $a=-27+r$ avec $0<=r<=8$. Donc $a in {-27,-26,-25,-24,-23,-22,-21,-20,-19}$.
- Si $a=54$ et $r=3$, alors $b q=51$ et $b>3$. Les diviseurs positifs de 51 sont 1, 3, 17, 51 ; seuls 17 et 51 conviennent.

$ (b,q) in {(17,3),(51,1)}. $
