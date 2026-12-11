// source-note: Correction manuscrite du 7 décembre 2026, recoupée avec le TD imprimé transmis précédemment.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 2 — Exercice 2 — Réduction des puissances

$ 2^6=64 equiv -1 quad (mod 13) $
$ 2^12 equiv 1 quad (mod 13) $
$ 3^3=27 equiv 1 quad (mod 13) $
$ 3^6 equiv 1 quad (mod 13) $

Comme $70=12 times 5+10=6 times 11+4$ :

$ 2^70 equiv 2^10 equiv 10 quad (mod 13) $
$ 3^70 equiv 3^4 equiv 3 quad (mod 13) $

Donc $2^70+3^70 equiv 0$ modulo 13.

Autre méthode des notes : $4 times 2^10 equiv 2^12 equiv 1$. Or $4 times (-3)+13=1$, donc l'inverse de 4 modulo 13 est 10.
