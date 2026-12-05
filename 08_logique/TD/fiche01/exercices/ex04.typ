// source-note: photographies du 25 novembre 2026 ; énoncé TD1 2026–2027 et notes manuscrites. Les compléments de vérification sont signalés. Correction complétée avec la démonstration manuscrite du 5 décembre 2026.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 1 — Exercice 4 — Induction structurelle

Soit $F$ une formule construite à partir des seuls connecteurs $or$ et $and$, et $p_1, dots, p_n$ ses variables. Si $v(p_i)=1$ pour tout $i$, montrer que $overline(v)(F)=1$.

== Démonstration par induction sur la construction

On fixe une valuation $v$ telle que $v(p_i)=1$ pour toute variable atomique. La propriété à démontrer est $overline(v)(F)=1$.

*Base.* Si $F=p_i$, la formule contient une seule proposition atomique, sans connecteur. Par hypothèse sur $v$,

$ overline(v)(F)=v(p_i)=1. $

*Hérédité.* Soient $G$ et $H$ deux sous-formules construites uniquement avec les connecteurs $and$ et $or$. Supposons, par hypothèse d'induction, que $overline(v)(G)=overline(v)(H)=1$.

- Si $F=(G and H)$, alors $overline(v)(F)=overline(v)(G) and overline(v)(H)=1 and 1=1$.
- Si $F=(G or H)$, alors $overline(v)(F)=overline(v)(G) or overline(v)(H)=1 or 1=1$.

*Conclusion.* Par induction structurelle, $overline(v)(F)=1$ pour toute formule $F$ construite uniquement à partir des variables atomiques et des connecteurs $and$ et $or$.

== Principe à retenir

Les sous-formules $G$ et $H$ peuvent être arbitrairement complexes : on ne se limite pas à ajouter une seule variable. Par exemple, dans $F=((p and (q or r)) or (s and t))$, on prend $G=(p and (q or r))$ et $H=(s and t)$.

L'induction structurelle suit les règles de construction de la formule, comme une fonction récursive qui traite les feuilles puis les nœuds de l'arbre syntaxique. Le cas de base porte sur les propositions atomiques ; l'hérédité couvre chaque constructeur autorisé.

*Remarque.* Cette preuve est valable au-delà de la seule forme normale conjonctive, évoquée dans l'ancienne transcription. Elle établit la consistance, pas nécessairement la validité : la valuation où toutes les variables valent 1 est un modèle, mais d'autres valuations peuvent rendre la formule fausse. Par exemple, $p and q$ vaut 0 lorsque $v(p)=0$ et $v(q)=1$.
