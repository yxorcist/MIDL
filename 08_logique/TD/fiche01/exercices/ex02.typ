// source-note: photographies du 25 novembre 2026 ; énoncé TD1 2026–2027 et notes manuscrites. Les compléments de vérification sont signalés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 1 — Exercice 2 — Arbres de décomposition syntaxique

== 1. Expression mal formée

$ (p or q and r) $ ne respecte pas la grammaire entièrement parenthésée du cours. Les deux parenthésages possibles sont $((p or q) and r)$ et $(p or (q and r))$. L'énoncé ne choisit pas entre les deux.

== 2. Disjonction

$ F = (p or (q => r)) $

Racine : disjonction ; fils gauche $p$, fils droit l'implication de $q$ vers $r$.

== 3. Conjonction

$ F = ((p and ((q => not p) and (q or r))) and (not r => q)) $

Arbre en notation préfixe, reconstruit à partir de l'énoncé et de la copie :

```text
AND
├─ AND
│  ├─ p
│  └─ AND
│     ├─ IMP(q, NOT(p))
│     └─ OR(q, r)
└─ IMP(NOT(r), q)
```

== 4. Conjonction avec négations imbriquées

$ F = (((p and not not not q) and r) and ((p => (t or q)) and not t)) $

```text
AND
├─ AND
│  ├─ AND(p, NOT(NOT(NOT(q))))
│  └─ r
└─ AND
   ├─ IMP(p, OR(t, q))
   └─ NOT(t)
```

Les trois négations successives sont conservées dans l'arbre syntaxique, même si elles peuvent être simplifiées sémantiquement.
