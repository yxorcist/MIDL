// source-note: photographies du 25 novembre 2026 ; énoncé TD1 2026–2027 et notes manuscrites. Les compléments de vérification sont signalés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 1 — Exercice 8 — Modélisation

Un logicien dit toujours la vérité et affirme :

- J'aime Marie ou j'aime Anne.
- Si j'aime Marie, alors j'aime Anne.

Notons $M$ : « j'aime Marie » et $A$ : « j'aime Anne ».

$ M or A $
$ M => A $

Supposons $A=0$. La première affirmation impose $M=1$, alors que la deuxième devient fausse. Contradiction. Donc $A=1$.

*Conclusion.* Il aime Anne. Rien ne permet de savoir s'il aime Marie, car les deux valuations $M=0$ et $M=1$ sont compatibles avec $A=1$.

La conclusion concorde avec l'annotation manuscrite du sujet.
