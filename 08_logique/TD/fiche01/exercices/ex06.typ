// source-note: TD1 2026–2027, page 2, exercice 6 (énoncé imprimé vérifié) ; correction manuscrite du 25 novembre 2026.
// Réorganisation du 5 décembre 2026 : une section par question, preuve par traduction récursive.
// La question 3 est distinguée de sa version avec constante fausse, utilisée dans la correction manuscrite.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 1 — Exercice 6 — Complétude fonctionnelle

== Question 1 — Conjonction et négation

*Énoncé.* Toute formule en logique propositionnelle est équivalente à une formule qui est construite uniquement avec $and$ et $not$.

*Idée.* On ne cherche pas à montrer que les formules utilisant $and$ et $not$ sont bien formées : cela découle de la grammaire. On cherche à éliminer tous les autres connecteurs sans changer la valeur de vérité, quelle que soit la valuation.

=== Règles de remplacement

Soient $A$ et $B$ deux formules quelconques. Les formules encadrées sont les règles de traduction à retenir pour les révisions.

#block(width: 100%, stroke: 0.8pt, inset: 9pt, radius: 3pt)[
  *Traduction vers* $and, not$

  $ A or B equiv not (not A and not B) $
  $ A => B equiv not (A and not B) $
  $ A <=> B equiv not (A and not B) and not (B and not A) $
]

La première règle vient de De Morgan ; la deuxième de $A => B equiv not A or B$ (exercice 5). Pour la troisième, on part de $(A => B) and (B => A)$ et on réutilise la règle de l'implication.

Les règles peuvent être vérifiées par tables de vérité (exemple pour la disjonction et l'implication) :

#table(
  columns: (auto, auto, 1fr, 1fr, 1fr, 1fr),
  inset: 4pt,
  align: center,
  [$A$], [$B$], [$A or B$], [$not (not A and not B)$], [$A => B$], [$not (A and not B)$],
  [1], [1], [1], [1], [1], [1],
  [1], [0], [1], [1], [0], [0],
  [0], [1], [1], [1], [1], [1],
  [0], [0], [0], [0], [1], [1],
)

=== Preuve générale (induction structurelle)

*Base.* Si $F=p$, on conserve la variable atomique.

*Hérédité.* Supposons que les sous-formules $A$ et $B$ possèdent des traductions $A'$ et $B'$ telles que $A equiv A'$ et $B equiv B'$, n'utilisant que $and$ et $not$.

On conserve les connecteurs autorisés ($not$, $and$). Pour les autres ($or$, $=>$, $<=>$), on applique les règles de remplacement ci-dessus à $A'$ et $B'$. La formule obtenue est équivalente à $F$ et n'utilise que les connecteurs autorisés.

*Conclusion.* Par induction structurelle, toute formule peut être ainsi traduite.

*Exemple de traduction.*
$ (p or q) => r equiv not (not (not p and not q) and not r). $

*À retenir.* Comme pour une transpilation récursive de l'AST, on traduit les sous-formules, puis leur connecteur parent. Inutile de recopier les règles de remplacement dans l'hérédité.

== Question 2 — Disjonction et négation

*Énoncé.* Toute formule en logique propositionnelle est équivalente à une formule qui est construite uniquement avec $or$ et $not$.

=== Règles de remplacement

#block(width: 100%, stroke: 0.8pt, inset: 9pt, radius: 3pt)[
  *Traduction vers* $or, not$

  $ A and B equiv not (not A or not B) $
  $ A => B equiv not A or B $
  $ A <=> B equiv not (not (not A or B) or not (not B or A)) $
]

La conjonction est traduite par De Morgan, l'implication par l'équivalence de l'exercice 5. Pour le biconditionnel, on réutilise exactement les deux règles précédentes, comme dans la résolution manuscrite du 5 décembre :

$ A <=> B equiv (A => B) and (B => A) $
$ quad equiv (not A or B) and (not B or A) $
$ quad equiv not (not (not A or B) or not (not B or A)). $

Une autre écriture équivalente, plus courte, est $not (not A or not B) or not (A or B)$.

=== Preuve générale

*Base.* On conserve les variables atomiques.

*Hérédité.* Supposons que $A equiv A'$ et $B equiv B'$, avec $A'$ et $B'$ construits uniquement avec $or$ et $not$. On conserve $or$ et $not$ ; pour les autres connecteurs, on applique les règles encadrées aux sous-formules traduites. Elles préservent l'équivalence et n'introduisent aucun connecteur interdit.

*Conclusion.* Toute formule admet une traduction équivalente en disjonctions et négations.

== Question 3 — Implication seule

*Énoncé.* Toute formule en logique propositionnelle est équivalente à une formule qui est construite uniquement avec $=>$.

=== Cas de l'énoncé littéral : sans constante fausse

L'affirmation est fausse si seules les variables atomiques et l'implication sont autorisées.

On fixe une valuation $v$ qui donne 1 à toutes les variables. Montrons par induction structurelle que toute formule construite uniquement avec l'implication vaut 1.

*Base.* $overline(v)(p)=v(p)=1$.

*Hérédité.* Si $overline(v)(A)=overline(v)(B)=1$, alors
$ overline(v)(A => B)=1 => 1=1. $

Toutes ces formules valent donc 1 sous cette valuation. Or $not p$ vaut 0 sous la même valuation. Elle ne peut être équivalente à aucune formule construite uniquement avec des variables et des implications.

*Conclusion.* L'implication seule ne suffit pas.

=== Cas de la correction manuscrite : avec la constante fausse

La correction introduit explicitement 0 ($bot$). En autorisant cette constante, le théorème devient vrai.

- Négation :
  $ not A equiv (A => bot). $
- Disjonction :
  $ A or B equiv (not A => B) equiv ((A => bot) => B). $
- Conjonction :
  $ A and B equiv not (A => not B) $
  $ quad equiv ((A => (B => bot)) => bot). $
- Équivalence : on exprime $(A => B) and (B => A)$ avec la règle de conjonction.
  $ A <=> B equiv (((A => B) => ((B => A) => bot)) => bot). $

Même induction structurelle qu'à la question 1 : on conserve les atomes, la constante fausse et les implications ; on applique les règles ci-dessus aux autres connecteurs.

*Conclusion.* L'ensemble des symboles $=>$ et $bot$ suffit ; l'implication seule ne suffit pas si $bot$ n'est pas autorisé.

== Remarque sur les constantes

Si la grammaire de départ comprend les constantes $top$ et $bot$, elles peuvent aussi être éliminées dans les questions 1 et 2 en utilisant une variable propositionnelle $p$ : avec $and, not$, on utilise $p and not p$ pour $bot$ et sa négation pour $top$ ; avec $or, not$, on utilise $p or not p$ pour $top$ et sa négation pour $bot$. Dans la question 3 avec $bot$ autorisé, $top equiv (bot => bot)$.
