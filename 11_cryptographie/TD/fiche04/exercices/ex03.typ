// source-note: Photos reçues le 28 décembre 2026 ; compléments calculés explicitement signalés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 4 — Exercice 3 — Inverse d'une clé affine

== 1. Composition

$ g(f(x)) equiv 23(17x+22)+14 equiv 391x+520 equiv x quad (mod 26). $

En effet $391=15 times 26+1$ et $520=20 times 26$. Le déchiffrement est la réciproque du chiffrement.

== 2. Conditions générales

Pour $f(x) equiv a x+b$ et $g(x) equiv a' x+b'$ modulo 26 :

$ g(f(x)) equiv a'a x+a'b+b' quad (mod 26). $

Pour retrouver $x$, il faut et il suffit que

$ a'a equiv 1 quad "et" quad a'b+b' equiv 0 quad (mod 26). $

Ainsi $a'=a^(-1)$ et $b' equiv -a^(-1)b$ modulo 26. La clé existe si $op("pgcd")(a,26)=1$.

== 3. Complément calculé

Pour $f(x) equiv 17x+8$, l'inverse de 17 modulo 26 est 23 ; $-23 times 8 equiv 24$ modulo 26.

$ g(x) equiv 23x+24 quad (mod 26). $
