// source-note: Photos reçues le 28 décembre 2026 ; compléments calculés explicitement signalés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 4 — Exercice 2 — Chiffrement affine

La clé est $y equiv 17x+22$ modulo 26, avec A = 0, ..., Z = 25.

== Question 1 : chiffrement de TEST

#table(columns: 5,align:center,[Message],[T],[E],[S],[T],
[Codage],[19],[4],[18],[19],
[Chiffrement],[7],[12],[16],[7],
[Chiffré],[H],[M],[Q],[H])

Le message chiffré est HMQH.

== Question 2 : déchiffrement

$26=17+9, quad 17=9+8, quad 9=8+1.$
$1=2 times 26-3 times 17.$

Donc $17^(-1) equiv -3 equiv 23$ modulo 26, d'où

$ x equiv 23(y-22) equiv 23y+14 quad (mod 26). $

Vérification : les valeurs 7, 12, 16, 7 redonnent 19, 4, 18, 19. On retrouve TEST.

== Question 3 — complément calculé à partir du sujet

#table(columns:6,align:center,[Chiffré],[N],[Z],[W],[P],[A],
[Codage],[13],[25],[22],[15],[0],
[Déchiffrement],[1],[17],[0],[21],[14],
[Clair],[B],[R],[A],[V],[O])

Le message NZWPA devient BRAVO.
