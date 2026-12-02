num(N,positivo) :- N>0, !.
num(0,nulo).
num(N,negativo) :- N<0.

% questao 7

produto(_, 0, 0) :- !.
produto(X, Y, R) :- Y1 is Y-1, produto(X, Y1, R1), R is X+R1.

% questao 8

binario(0, "0") :- !.
binario(1, "1") :- !.
binario(X, R) :- Y is X mod 2, X1 is X//2, binario(X1, R1), string_concat(R1, Y, R).