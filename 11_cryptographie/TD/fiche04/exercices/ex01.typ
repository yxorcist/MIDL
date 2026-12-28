// source-note: Photos reçues le 28 décembre 2026 ; compléments calculés explicitement signalés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 4 — Exercice 1 — Chiffrement de César

Avec le codage A = 0, B = 1, ..., Z = 25 :

$ y equiv x+4 quad (mod 26) $
$ x equiv y-4 equiv y+22 quad (mod 26) $

#table(columns: 7, align:center, [Message],[A],[L],[L],[E],[Z],[Y],
[Codage],[0],[11],[11],[4],[25],[24],
[Chiffrement],[4],[15],[15],[8],[3],[2],
[Chiffré],[E],[P],[P],[I],[D],[C])

Le message « ALLEZ-Y ! » devient « EPPID-C ! ».

Pour déchiffrer « SR C ZE ! » :

#table(columns: 6,align:center,[Chiffré],[S],[R],[C],[Z],[E],
[Codage],[18],[17],[2],[25],[4],
[Déchiffrement],[14],[13],[24],[21],[0],
[Message],[O],[N],[Y],[V],[A])

Le message est « ON Y VA ! ». L'énoncé est confirmé par le nouveau sujet.
