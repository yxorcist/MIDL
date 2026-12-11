// source-note: TD3 imprimé 2026–2027, page 2, exercice 4. Correction recoupée avec les notes manuscrites du 7 décembre 2026.
#set page(paper: "a4", margin: 2cm)
#set text(lang: "fr", size: 11pt)
#set par(justify: true, leading: 0.65em)

= TD 3 — Exercice 4 — Modélisation en logique des prédicats

== Question 1

Le barbier d'Aubière rase tous les hommes qui ne se rasent pas eux-mêmes.

On note $b$ la constante « Barbier d'Aubière » et $"Rase"(x,y)$ le prédicat « $x$ rase $y$ ».

En supposant que le domaine de quantification est l'ensemble des hommes (aucun prédicat Homme n'est fourni) :

$ forall x (not "Rase"(x,x) => "Rase"(b,x)) $

Si le domaine est plus large et si l'on ajoute un prédicat auxiliaire $"Homme"(x)$ (non fourni dans l'énoncé), la formule devient :

$ forall x (("Homme"(x) and not "Rase"(x,x)) => "Rase"(b,x)) $

La négation porte sur le fait de se raser soi-même ; la conclusion doit être dans le conséquent de l'implication.

L'implication suffit : l'énoncé dit que le barbier rase tous ceux qui ne se rasent pas eux-mêmes, mais ne précise pas qu'il rase uniquement ceux-là. Il ne faut donc pas remplacer l'implication par une équivalence.

== Question 2

Il y a exactement un bar au campus des Cézeaux.

- $"Bar"(x)$ : $x$ est un bar.
- $"Campuscezeaux"(x)$ : $x$ se trouve au campus des Cézeaux.
- $"Egal"(x,y)$ : $x$ est égal à $y$.

$ exists x ("Bar"(x) and "Campuscezeaux"(x) and
  forall y (("Bar"(y) and "Campuscezeaux"(y)) => "Egal"(x,y))) $

La première partie affirme l'existence d'un bar au campus. La dernière condition impose que tout autre objet possédant ces deux propriétés soit égal au bar choisi.

Il s'agit du schéma « existence + unicité ». La formule n'interdit pas l'existence de bars ailleurs.

== Question 3

Tous les étudiants auront leur diplôme s'ils étudient.

- $"Etudiant"(x)$ : $x$ est étudiant.
- $"Etudie"(x)$ : $x$ étudie.
- $"AvoirDiplome"(x)$ : $x$ aura son diplôme.

$ forall x (("Etudiant"(x) and "Etudie"(x)) => "AvoirDiplome"(x)) $

Formulation équivalente :

$ forall x ("Etudiant"(x) => ("Etudie"(x) => "AvoirDiplome"(x))) $

La propriété est imposée uniquement aux objets qui sont à la fois étudiants et qui étudient. L'énoncé ne précise pas ce qui arrive aux étudiants qui n'étudient pas.
