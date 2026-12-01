%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%% FATOS %%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% loves(a,b) significa a ama b
loves(vincent, mia).
loves(marcellus, mia).
loves(mia, john).
loves(pumpkin, honey_bunny).
loves(honey_bunny, pumpkin).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%% REGRAS %%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% jealousOf(a, b) significa a tem ciume de b se b ama outrem
jealousOf(X, Y) :- 
    loves(X, Z),
    loves(Y, Z).

% jealousOf(a,b) significa a tem ciume de b
inJealouslyRelation(X) :- jealousOf(X, _).
inJealouslyRelation(X) :- jealousOf(_, X).

% safeFriendship(a,b) significa que nao ha ciumes entre a e b
safeFriendship(X, Y) :- \+ jealousOf(X, Y).

% sad(a) significa que a gosta de alguem que gosta de outro/a
sad(X) :- loves(X, Y), loves(Y, _).

% happy(a) significa que a gosta de alguem que gosta dele/a
happy(X) :- loves(X, Y), loves(Y, X).

% hopeful(a) significa que 'a' gosta de alguem que 
% nao gosta dele (ainda), mas tb nao gosta de outro 
hopeful(X) :- loves(X, Y), \+ loves(Y, X), \+ loves(Y, _).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%% CONSULTAS PRE-DEFINIDAS %%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
/** <examples>

?- loves(X, mia).
?- jealousOf(X, Y).
?- trace, loves(X, mia).
?- trace, jealousOf(X, Y).
?- safeFriendship(vincent, marcellus).
?- safeFriendship(vincent, pumpkin).
?- safeFriendship(vincent, john).

?- sad(X).
?- happy(X).
?- hopeful(X).

*/

