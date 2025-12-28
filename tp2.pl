% Faits
couleur(pomme, rouge).
couleur(ballon, bleu).
couleur(citron, jaune).

mange(romain, pomme).
mange(lea, citron).
mange(sarah, pomme).

% Faits 2
couleur(carotte, orange).
mange(bob, carotte).
mange(claire, banane).

% Types fruits
type(pomme, fruit).
type(citron, fruit).
type(banane, fruit).

% Exercice 2

% Régles
aime(X, Y) :-
	mange(X, Y).

aime_fruit(Personne) :-
	mange(Personne, Objet),
	type(Objet, fruit).

meme_couleur(X, Y) :-
	couleur(X, Couleur),
	couleur(Y, Couleur),
	X \= Y.

aiment_la_meme_chose(A, B) :-
	mange(A, Chose),
	mange(B, Chose),
	A \= B.

%Exercice 3
longueur([], 0).
longueur([_|T], N) :-
	longueur(T, N1),
	N is N1 + 1.

%Explication : première ligne cas base : liste vide =0, deuxième ligne cas récursif : compte le reste T et ajoute 1

%Underscore = variable anonyme, sa valeur ne nous intéresse pas

%Exercice 4
somme([], 0).
somme([T|Q], S) :-
	somme(Q, S1),
	S is T + S1.
%Tests demandés ok

%Partie 4

% Exercice 5

homme(pierre).
homme(luc).
homme(andre).

femme(marie).
femme(sara).

parent(pierre, luc).
parent(marie, luc).
parent(andre, pierre).
parent(sara, marie).

%Grand-parent
grand_parent(GP, E) :-
	parent(GP, P),
	parent(P, E).

%Ancêtre
ancetre(A, E) :-
	parent(A, E).
ancetre(A, E) :-
	parent(A, P),
	ancetre(P, E).

%Frère ou soeur
frere_ou_soeur(A, B) :-
	parent(P, A),
	parent(P, B),
	A \= B.

%Père
mere(M, E) :-
	femme(M),
	parent(M, E).

%Mère
pere(P, E) :-
	homme(P),
	parent(P, E).

%Tests :
%9 ?- grand_parent(sara, luc).
%true.
%10 ?- ancetre(andre, luc).
%true .
%11 ?- frere_ou_soeur(luc, X).
%false.

%Exercice 7
membre(X, [X|_]).         
membre(X, [_|Q]) :-
	membre(X, Q).

%Exercice 8
max_liste([X], X).  

max_liste([H|T], Max) :-
	max_liste(T, MaxT),
	(H > MaxT ->
	Max = H;
	Max = MaxT).   