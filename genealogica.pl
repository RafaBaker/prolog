% ==== PAI E MÃE ====
% PAIS
pai(ivo, eva).
pai(gil, rai).
pai(gil, clo).
pai(gil, ary).
pai(rai, noe).
pai(ary, gal).

% MÃES
mae(ana, eva).
mae(bia, rai).
mae(bia, clo).
mae(bia, ary).
mae(lia, gal).
mae(eva, noe).

% ==== SEXO =====

homem(ivo).
homem(gil).
homem(rai).
homem(ary).
homem(noe).

mulher(ana).
mulher(bia).
mulher(eva).
mulher(clo).
mulher(lia).
mulher(gal).

% ==== GEROU ==== 

gerou(X,Y) :- pai(X, Y).
gerou(X,Y) :- mae(X, Y).

% ==== OUTRAS RELAÇÕES ====
filho(X, Y) :- homem(X), gerou(Y, X).
filha(X, Y) :- mulher(X), gerou(Y, X).

irmao(X, Y) :- filho(X, P), filho(Y, P).
irma(X, Y) :- filha(X, P), filho(Y, P).

tio(X, Y) :- gerou(G, Y), irmao(X, G).
tia(X, Y) :- gerou(G, Y), irma(X, G).

primo(X, Y) :- tio(T, Y), filho(X, T).
primo(X, Y) :- tia(T, Y), filho(X, T).

prima(X, Y) :- tio(T, Y), filha(X, T).
prima(X, Y) :- tia(T, Y), filha(X, T).

% ========= QUESTÃO 2 =========

feliz(X) :- gerou(X, _).

casal(X, Y) :- gerou(X, F), gerou(Y, F).

