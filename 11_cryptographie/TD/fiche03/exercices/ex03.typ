// source-note: Nouveau lot de photographies manuscrites du 7 décembre 2026 ; compléments calculés signalés.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 3 — Exercice 3 — Application du petit théorème de Fermat

== Rappel

Pour tout nombre premier $p$ et tout entier $a$, $a^p equiv a$ modulo $p$. Si $p$ ne divise pas $a$, c'est équivalent à $a^(p-1) equiv 1$ modulo $p$.

== Recherche des nombres premiers p divisant $2^p+1$

Soit $p>=3$ premier. Fermat donne $2^p equiv 2$ modulo $p$. Donc

$ 2^p+1 equiv 3 quad (mod p). $

Si $p divides (2^p+1)$, alors $p divides 3$, d'où $p=3$. Réciproquement, $2^3+1=9$ est divisible par 3. Le cas $p=2$ ne convient pas, puisque $2^2+1=5$.

La seule solution est $p=3$. La réciproque et le cas $p=2$ sont des compléments à la démonstration manuscrite.
