// source-note: Correction manuscrite partielle du 7 décembre 2026 ; énoncé et clé non visibles.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 4 — Exercice 2 — Chiffrement de TEST (partiel)

La photo montre les valeurs suivantes :

#table(columns: 5,align:center,[Message],[T],[E],[S],[T],
[Codage],[19],[4],[18],[19],
[Chiffrement],[7],[12],[16],[7],
[Chiffré],[H],[M],[Q],[H])

La clé ou la fonction de chiffrement n'est pas explicitement lisible. Si l'on suppose un chiffrement affine modulo 26, ces valeurs sont compatibles avec $y equiv 17x+22$ modulo 26.

En effet $17 times 19+22 equiv 7$, $17 times 4+22 equiv 12$ et $17 times 18+22 equiv 16$ modulo 26. L'inverse de 17 est 23 ; la formule de déchiffrement serait alors $x equiv 23(y-22)$ modulo 26.

Cette fonction est une déduction conditionnelle, pas une transcription de l'énoncé. Le reste de l'exercice n'est pas documenté.
