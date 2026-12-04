// source-note: photographies du 25 novembre 2026 ; énoncé TD1 2026–2027 et notes manuscrites. Les compléments de vérification sont signalés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 1 — Exercice 4 — Induction structurelle

Soit $F$ une formule construite à partir des seuls connecteurs $or$ et $and$, et $p_1, dots, p_n$ ses variables. Si $v(p_i)=1$ pour tout $i$, montrer que $overline(v)(F)=1$.

== Démonstration par induction sur la construction

*Base.* Si $F=p_i$, alors $overline(v)(F)=v(p_i)=1$.

*Hérédité.* Soient $G$ et $H$ deux formules telles que $overline(v)(G)=overline(v)(H)=1$.

- Si $F=(G and H)$, alors $overline(v)(F)=1 and 1=1$.
- Si $F=(G or H)$, alors $overline(v)(F)=1 or 1=1$.

Ces deux règles couvrent toutes les constructions autorisées. Par induction structurelle, le résultat est vrai pour toute formule de la grammaire.

*Remarque.* Cette preuve est valable au-delà de la seule forme normale conjonctive, évoquée dans l'ancienne transcription. Elle établit la consistance, pas nécessairement la validité.
