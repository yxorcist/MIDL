// source-note: photographies du 25 novembre 2026 ; énoncé TD1 2026–2027 et notes manuscrites. Les compléments de vérification sont signalés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 1 — Exercice 2 — Arbres de décomposition syntaxique

== 1. Expression mal formée

$ (p or q and r) $ ne respecte pas la grammaire entièrement parenthésée du cours. Les deux parenthésages possibles sont $((p or q) and r)$ et $(p or (q and r))$. L'énoncé ne choisit pas entre les deux. Une convention donnant priorité à la conjonction sur la disjonction permettrait de retenir le second parenthésage, comme en programmation. Cependant, le cours ne fixe pas cette priorité entre les connecteurs binaires et exige ici un parenthésage explicite.

Méthode : identifier le connecteur principal, puis décomposer récursivement ses opérandes. Les variables atomiques sont les feuilles (aucun fils), la négation possède un seul fils et les connecteurs binaires exactement deux fils.

Par exemple, pour $(p or (q and r))$ :

```text
∨
├─ p
└─ ∧
   ├─ q
   └─ r
```

== 2. Disjonction

$ F = (p or (q => r)) $

Racine : disjonction ; fils gauche $p$, fils droit l'implication de $q$ vers $r$.

```text
∨
├─ p
└─ →
   ├─ q
   └─ r
```

== 3. Conjonction

$ F = ((p and ((q => not p) and (q or r))) and (not r => q)) $

Arbre syntaxique détaillé :

```text
∧
├─ ∧
│  ├─ p
│  └─ ∧
│     ├─ →
│     │  ├─ q
│     │  └─ ¬
│     │     └─ p
│     └─ ∨
│        ├─ q
│        └─ r
└─ →
   ├─ ¬
   │  └─ r
   └─ q
```

== 4. Conjonction avec négations imbriquées

$ F = (((p and not not not q) and r) and ((p => (t or q)) and not t)) $

```text
∧
├─ ∧
│  ├─ ∧
│  │  ├─ p
│  │  └─ ¬
│  │     └─ ¬
│  │        └─ ¬
│  │           └─ q
│  └─ r
└─ ∧
   ├─ →
   │  ├─ p
   │  └─ ∨
   │     ├─ t
   │     └─ q
   └─ ¬
      └─ t
```

Les trois négations successives sont conservées dans l'arbre syntaxique, même si elles peuvent être simplifiées sémantiquement.
