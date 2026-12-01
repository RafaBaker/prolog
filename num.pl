num(N,positivo) :- N>0, !.
num(0,nulo).
num(N,negativo) :- N<0.

% questao 7

produto(_, 0, 0) :- !.
produto(X, Y, R) :- Y1 is Y-1, produto(X, Y1, R1), R is X+R1.
