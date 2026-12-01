% FATOS 
genitor_(joana,joao).
genitor_(joao,jose).
genitor_(joao,maria).
genitor_(jose,ana).
genitor_(jose,paulo).
genitor_(maria,pedro).

casad_s(rafael, maria).
casad_s(thais, joao).

% REGRAS

irm_(X, Y) :- genitor_(Z, X), genitor_(Z, Y).

prim_(X, Y) :- \+ irm_(X,Y), genitor_(Z, X), genitor_(W, Y), irm_(Z, W).

net_(X, Y) :- genitor_(Z, X), genitor_(Y, Z).

descendente(X, Y) :- genitor_(Y, X).
descendente(X, Y) :- genitor_(Z, X), descendente(Z, Y).

solteir_(X) :- \+ casad_s(X, _), \+ casad_s(_, X).

filh_unic_(X) :- \+ irm_(X, _).
