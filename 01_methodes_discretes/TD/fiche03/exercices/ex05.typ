// Énoncé : TD03_ensembles-fonctions.pdf.
// Correction révisée d'après les réponses de l'étudiant.

#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD03 — Exercice 5

Soit $Sigma=\{a,b\}$. On définit l'application

$ f: Sigma^* -> Sigma^*, quad f(w)=a w. $

Attention : $Sigma^*$ contient le mot vide $epsilon$, contrairement à $Sigma^+$ qui contient uniquement les mots non vides. En particulier, $f(epsilon)=a$.

== 1(a). Injectivité

Soient $u,v in Sigma^*$.

$ f(u)=f(v) ==> a u=a v ==> u=v. $

La dernière implication s'obtient en supprimant le premier symbole $a$ des deux mots.

Donc $f$ est injective.

L'existence d'une image pour chaque entrée prouve que $f$ est une application, et non qu'elle est injective. Par exemple, $g(x)=x^2$ sur $RR$ n'est pas injective car $g(-2)=g(2)=4$ alors que $-2 != 2$.

== 1(b). Surjectivité

Tout mot de la forme $f(w)=a w$ commence par $a$.

Or $b in Sigma^*$ ne commence pas par $a$. Il n'a donc aucun antécédent par $f$.

Ainsi, $f$ n'est pas surjective.

*Conclusion :* $f$ est injective, non surjective et donc non bijective.
