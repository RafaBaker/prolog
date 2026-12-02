% aresta(Origem, Destino, Km)


% QUESTÃO a)
aresta(a, b, 25).
aresta(a, d, 23).
aresta(b, c, 19).
aresta(b, e, 32).
aresta(c, d, 14).
aresta(c, f, 28).
aresta(d, f, 30).
aresta(e, f, 26).

% QUESTÃO b)

dist(A,B,D) :- aresta(A, B, D). % colocar '!'?
dist(A,B,D) :- dist(A, C, D1), dist(C, B, D2), D is D1+D2.


% QUESTÃO c)

rota(A, B, [B]) :- aresta(A, B, _), !.
rota(A, B, R) :- aresta(A, C, _), rota(C, B, R1), R = [C | R1].