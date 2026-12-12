// Correction simplifiée à partir des constructions travaillées avec l'étudiant.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= Exercice 8

Soit $U = \{0,1\}^*$ l'ensemble des mots binaires finis et $epsilon$ le mot vide.
Dans chaque question, l'ensemble est le plus petit ensemble contenant les bases et stable par les règles données.

== 1. Mots contenant exactement un $0$

*Base :* $0 in E_1$.

*Règles :* pour tout $m in E_1$, $1 m in E_1$ et $m 1 in E_1$.

*Validité :* la base contient un seul $0$ et les règles n'ajoutent que des $1$.

*Complétude :* tout mot contenant un seul $0$ est de la forme $1^p 0 1^q$, avec $p,q in NN$. On l'obtient en ajoutant $p$ fois un $1$ à gauche et $q$ fois un $1$ à droite de la base.

== 2. Entiers pairs écrits en binaire sans zéro inutile en tête

*Base :* $0 in E_2$.

*Règle :* pour tout $m in E_2$ et tout $u in U$, $1 u m in E_2$.

*Validité :* la base représente zéro. Tout autre mot construit commence par $1$ et se termine par $0$, car le mot $m$ se termine par $0$. Il représente donc un entier pair sans zéro initial inutile.

*Complétude :* zéro est la base. Tout entier pair strictement positif possède une écriture canonique de la forme $1 u 0$, avec $u in U$. Il suffit d'appliquer la règle à $m = 0$.

== 3. Mots ne contenant pas deux $0$ consécutifs

*Bases :* $epsilon in E_3$ et $0 in E_3$.

*Règles :* pour tout $m in E_3$, $m 1 in E_3$ et $m 10 in E_3$ (où $10$ désigne le mot formé des symboles $1$ et $0$).

*Validité :* les bases ne contiennent pas deux $0$ consécutifs. Ajouter un $1$ ou le mot $10$ n'en crée pas.

*Complétude :* par récurrence forte sur la longueur. Le mot vide et le mot $0$ sont des bases. Tout autre mot valide se termine par $1$ ou par $10$. En retirant ce suffixe, on obtient un mot valide strictement plus court, qui appartient à $E_3$ par hypothèse de récurrence. La règle correspondante reconstruit le mot initial.
